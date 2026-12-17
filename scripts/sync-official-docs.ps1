#requires -Version 5.1
<#
.SYNOPSIS
同步 / 克隆官方参考仓库（zeppos-docs 与 zeppos-samples）。Windows PowerShell 版本。

.DESCRIPTION
安全原则：
  - 只做 clone / fetch / merge --ff-only；绝不 reset --hard、绝不 clean、绝不覆盖本地修改。
  - 工作区不干净（有本地修改/未跟踪文件）时跳过该仓库并提示，不做任何写操作。
  - 本地分支与上游分叉（无法 fast-forward）时跳过并提示，交给人处理。
  - 支持通过环境变量覆盖仓库地址与目录，方便测试。
  - 目录缺失或为空时优先尝试父仓库 git submodule 初始化。

退出码：0 = 全部已是最新或已更新；2 = 至少一个仓库被跳过/失败（本地已有内容保持原样）。
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Continue'
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }

function Write-Log([string]$Message) { Write-Host "[sync] $Message" }
function Write-Warn([string]$Message) { [Console]::Error.WriteLine("[sync][注意] $Message") }

$ScriptDir = $PSScriptRoot
$SkillRoot = Split-Path -Parent $ScriptDir

$DocsDir = if ($env:ZEPP_DOCS_DIR) { $env:ZEPP_DOCS_DIR } else { Join-Path $SkillRoot 'references\official-docs\zeppos-docs' }
$SamplesDir = if ($env:ZEPP_SAMPLES_DIR) { $env:ZEPP_SAMPLES_DIR } else { Join-Path $SkillRoot 'references\official-samples\zeppos-samples' }
$DocsUrl = if ($env:ZEPP_DOCS_URL) { $env:ZEPP_DOCS_URL } else { 'https://github.com/zepp-health/zeppos-docs.git' }
$SamplesUrl = if ($env:ZEPP_SAMPLES_URL) { $env:ZEPP_SAMPLES_URL } else { 'https://github.com/zepp-health/zeppos-samples.git' }
$Branch = if ($env:ZEPP_BRANCH) { $env:ZEPP_BRANCH } else { 'main' }

# Git for Windows：开启长路径支持（避免深层路径克隆失败），并规避 HTTP/2 与大仓库问题（不写全局配置）。
$GitOpts = @('-c', 'http.version=HTTP/1.1', '-c', 'http.postBuffer=524288000', '-c', 'core.longpaths=true')

$script:FreshCloned = 0
$script:Updated = 0
$script:Skipped = 0

function Test-GitRepo {
    param([string]$Dir)
    # 注意：不使用 rev-parse --is-inside-work-tree。npx skills 复制安装后子模块里的 .git
    # 是相对父 .git/modules 的失效 gitdir 指针，rev-parse 会向父目录回溯并返回 "false"（退出码 0），
    # 不能用来判断本目录是否是仓库。
    if (-not (Test-Path -LiteralPath (Join-Path $Dir '.git'))) { return $false }
    $inside = & git -C $Dir rev-parse --show-toplevel 2>$null
    if ($LASTEXITCODE -ne 0) { return $false }
    $top = (($inside -join "`n")).Trim()
    if (-not $top) { return $false }
    return ((Get-NormalizedPath $top) -eq (Get-NormalizedPath $Dir))
}

function Test-Clean {
    param([string]$Dir)
    $out = & git -C $Dir status --porcelain 2>$null
    if ($LASTEXITCODE -ne 0) { return $false }
    return (($out -join "`n").Trim() -eq '')
}

function Test-AbsentOrEmpty {
    param([string]$Dir)
    if (-not (Test-Path -LiteralPath $Dir)) { return $true }
    if (-not (Test-Path -LiteralPath $Dir -PathType Container)) { return $false }
    return (@(Get-ChildItem -LiteralPath $Dir -Force -ErrorAction SilentlyContinue).Count -eq 0)
}

# 判断参考目录是否内容就绪（不依赖 git 元数据；空目录/半成品不算就绪）。
function Test-ContentReady {
    param([string]$Kind, [string]$Dir)
    if ($Kind -eq 'docs') {
        $api = Join-Path $Dir 'docs\reference\device-app-api\newAPI'
        if (-not (Test-Path -LiteralPath $api -PathType Container)) { return $false }
        return (@(Get-ChildItem -LiteralPath $api -Recurse -File -Filter '*.mdx' -ErrorAction SilentlyContinue).Count -gt 0)
    }
    foreach ($sub in @('application', 'watchface', 'workout-extensions')) {
        $p = Join-Path $Dir $sub
        if (-not (Test-Path -LiteralPath $p -PathType Container)) { return $false }
        if (@(Get-ChildItem -LiteralPath $p -Recurse -File -Filter 'app.json' -ErrorAction SilentlyContinue).Count -eq 0) { return $false }
    }
    return $true
}

function Move-IncompleteAside {
    param([string]$Dir)
    $parent = Split-Path -Parent $Dir
    $leaf = Split-Path -Leaf $Dir
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backup = Join-Path $parent ("${leaf}.incomplete-${stamp}")
    $n = 1
    while (Test-Path -LiteralPath $backup) {
        $backup = Join-Path $parent ("${leaf}.incomplete-${stamp}-${n}")
        $n++
    }
    try {
        Move-Item -LiteralPath $Dir -Destination $backup -Force -ErrorAction Stop
        return $backup
    } catch {
        return $null
    }
}

function Get-Describe {
    param([string]$Dir)
    $head = (& git -C $Dir rev-parse --short HEAD 2>$null) -join ''
    $date = (& git -C $Dir log -1 --format=%cI 2>$null) -join ''
    if (-not $head) { $head = '?' }
    if (-not $date) { $date = '?' }
    return "$head ($date)"
}

function Get-NormalizedPath([string]$Path) {
    try {
        return [System.IO.Path]::GetFullPath($Path).TrimEnd('\', '/').ToLowerInvariant()
    } catch {
        return $Path.TrimEnd('\', '/').ToLowerInvariant()
    }
}

function Invoke-SubmoduleInit {
    param([string]$Name, [string]$Dir)

    $rootFull = Get-NormalizedPath $SkillRoot
    $dirFull = Get-NormalizedPath $Dir
    $prefix = $rootFull.TrimEnd('\', '/') + [System.IO.Path]::DirectorySeparatorChar
    if (-not $dirFull.StartsWith($prefix)) { return $false }

    if (-not (Test-Path -LiteralPath (Join-Path $SkillRoot '.gitmodules'))) { return $false }
    if (-not (Test-GitRepo $SkillRoot)) { return $false }

    $rel = $dirFull.Substring($prefix.Length).Replace('\', '/')
    $gmOut = & git config -f (Join-Path $SkillRoot '.gitmodules') --get-regexp '\.path$' 2>$null
    if ($LASTEXITCODE -ne 0) { return $false }
    $registered = $false
    foreach ($line in @($gmOut)) {
        $parts = @($line -split '\s+')
        if ($parts.Count -ge 2 -and $parts[$parts.Count - 1] -eq $rel) { $registered = $true }
    }
    if (-not $registered) { return $false }

    Write-Log "${Name}：通过 git submodule 初始化（${rel}）..."
    & git @GitOpts -C $SkillRoot submodule update --init --depth 1 -- $rel
    if ($LASTEXITCODE -ne 0) { return $false }
    return (Test-GitRepo $Dir)
}

function Invoke-SyncRepo {
    param([string]$Name, [string]$Kind, [string]$Dir, [string]$Url)

    if (Test-AbsentOrEmpty $Dir) {
        if (Invoke-SubmoduleInit -Name $Name -Dir $Dir) {
            $script:FreshCloned++
            Write-Log "${Name}：子模块初始化完成 $(Get-Describe $Dir)"
        } else {
            Write-Log "${Name}：目录不存在或为空，开始浅克隆 ${Url} (branch: ${Branch}) ..."
            $parent = Split-Path -Parent $Dir
            if ($parent -and -not (Test-Path -LiteralPath $parent)) {
                New-Item -ItemType Directory -Force -Path $parent | Out-Null
            }
            & git @GitOpts clone --depth 1 --single-branch --branch $Branch $Url $Dir
            if ($LASTEXITCODE -eq 0) {
                $script:FreshCloned++
                Write-Log "${Name}：克隆完成 $(Get-Describe $Dir)"
                return $true
            }
            Write-Warn "${Name}：克隆失败。若目录被部分创建，请人工检查后删除再重试；本脚本不会清理已有目录。"
            return $false
        }
    }

    if (-not (Test-GitRepo $Dir)) {
        if (Test-ContentReady -Kind $Kind -Dir $Dir) {
            Write-Warn "${Name}：${Dir} 参考内容已就绪，但 git 元数据失效（常见于 npx skills 复制安装），跳过同步并保持原样。"
            $script:Skipped++
            return $false
        }
        # 目录不完整（例如 npx skills 旧版复制中断/半成品）：不删除，改名备份后重新克隆。
        if (-not (Test-Path -LiteralPath $Dir -PathType Container)) {
            Write-Warn "${Name}：${Dir} 已存在但不是目录，为避免覆盖本地内容已跳过。"
            $script:Skipped++
            return $false
        }
        $backup = Move-IncompleteAside -Dir $Dir
        if (-not $backup) {
            Write-Warn "${Name}：${Dir} 内容不完整且无法改名备份，请人工检查后删除再重试。"
            $script:Skipped++
            return $false
        }
        Write-Warn "${Name}：检测到不完整的参考目录，已改名备份到 ${backup}（不会删除），开始重新克隆 ..."
        $parent = Split-Path -Parent $Dir
        if ($parent -and -not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Force -Path $parent | Out-Null
        }
        & git @GitOpts clone --depth 1 --single-branch --branch $Branch $Url $Dir
        if ($LASTEXITCODE -eq 0) {
            $script:FreshCloned++
            Write-Log "${Name}：重新克隆完成 $(Get-Describe $Dir)"
            return $true
        }
        Write-Warn "${Name}：重新克隆失败；原目录保留在 ${backup}。"
        return $false
    }

    if (-not (Test-Clean $Dir)) {
        Write-Warn "${Name}：工作区有本地修改/未跟踪文件，已跳过同步并保持原样（不会 reset / checkout / clean）。"
        Write-Warn "${Name}：如确需同步，请先自行提交、暂存或备份这些修改后重新运行。"
        $script:Skipped++
        return $false
    }

    $before = (& git -C $Dir rev-parse HEAD 2>$null) -join ''
    if (-not $before) { $before = '?' }
    Write-Log "${Name}：当前 $(Get-Describe $Dir)，fetch origin/${Branch} ..."

    # 已存在的浅克隆仓库使用普通 fetch（不加 --depth 1），避免新提交变成无父提交的浅边界。
    & git @GitOpts -C $Dir fetch origin $Branch
    if ($LASTEXITCODE -ne 0) {
        Write-Warn "${Name}：fetch 失败（网络或远程问题），本地内容保持不变。"
        $script:Skipped++
        return $false
    }

    $remoteHead = (& git -C $Dir rev-parse FETCH_HEAD 2>$null) -join ''
    if (-not $remoteHead) { $remoteHead = '?' }
    if ($before -eq $remoteHead) {
        Write-Log "${Name}：已是最新（$($before.Substring(0, [Math]::Min(7, $before.Length)))）。"
        return $true
    }

    & git -C $Dir merge --ff-only FETCH_HEAD
    if ($LASTEXITCODE -eq 0) {
        $script:Updated++
        $b7 = $before.Substring(0, [Math]::Min(7, $before.Length))
        $r7 = $remoteHead.Substring(0, [Math]::Min(7, $remoteHead.Length))
        Write-Log "${Name}：已更新 ${b7} -> ${r7}（$(Get-Describe $Dir)）"
        return $true
    }

    Write-Warn "${Name}：无法 fast-forward（本地分支与上游分叉），已跳过，本地内容保持不变。"
    $script:Skipped++
    return $false
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Warn '未找到 git，无法同步官方仓库。'
    exit 2
}

Write-Log "Skill 根目录：${SkillRoot}"
Write-Log "Docs 目录：${DocsDir}"
Write-Log "Samples 目录：${SamplesDir}"
Write-Log '本脚本只执行 clone / fetch / merge --ff-only，不会 reset 或覆盖本地修改。'

$failed = $false
if (-not (Invoke-SyncRepo -Name 'zeppos-docs' -Kind 'docs' -Dir $DocsDir -Url $DocsUrl)) { $failed = $true }
if (-not (Invoke-SyncRepo -Name 'zeppos-samples' -Kind 'samples' -Dir $SamplesDir -Url $SamplesUrl)) { $failed = $true }

Write-Log "完成：新克隆/初始化 $($script:FreshCloned) 个，更新 $($script:Updated) 个，跳过/失败 $($script:Skipped) 个。"
if ($failed) {
    Write-Warn '有仓库未同步（见上）。同步后建议运行 scripts/check-docs-status.ps1 并核对索引统计是否变化。'
    exit 2
}
Write-Log '同步完成。建议运行 scripts/check-docs-status.ps1 校验状态与统计。'
exit 0
