#requires -Version 5.1
<#
.SYNOPSIS
初始化 / 补齐官方参考子模块（zeppos-docs 与 zeppos-samples）。Windows PowerShell 版本。

.DESCRIPTION
克隆本 Skill 仓库后、首次调用 Skill 时运行一次即可；脚本幂等。
  - 参考目录已有内容（含 npx skills 复制安装）：直接返回 0。
  - 若当前目录是本 Skill 的 git 仓库：执行 git submodule update --init --depth 1。
  - 若是复制安装（没有父 .git 仓库）：回退到 scripts/sync-official-docs.ps1 直接浅克隆。
安全原则：只做缺失补齐与 submodule 初始化，不 reset、不覆盖已有本地修改。
退出码：0 = 两个参考仓库均可用；2 = 初始化失败。
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Continue'
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }

function Write-Log([string]$Message) { Write-Host "[init] $Message" }
function Write-Warn([string]$Message) { [Console]::Error.WriteLine("[init][注意] $Message") }

$ScriptDir = $PSScriptRoot
$SkillRoot = Split-Path -Parent $ScriptDir

$DocsDir = if ($env:ZEPP_DOCS_DIR) { $env:ZEPP_DOCS_DIR } else { Join-Path $SkillRoot 'references\official-docs\zeppos-docs' }
$SamplesDir = if ($env:ZEPP_SAMPLES_DIR) { $env:ZEPP_SAMPLES_DIR } else { Join-Path $SkillRoot 'references\official-samples\zeppos-samples' }

# Git for Windows：开启长路径支持（避免深层路径克隆失败），并规避 HTTP/2 与大仓库问题（不写全局配置）。
$GitOpts = @('-c', 'http.version=HTTP/1.1', '-c', 'http.postBuffer=524288000', '-c', 'core.longpaths=true')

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

function Test-DocsContent {
    param([string]$Dir)
    $api = Join-Path $Dir 'docs\reference\device-app-api\newAPI'
    if (-not (Test-Path -LiteralPath $api -PathType Container)) { return $false }
    return (@(Get-ChildItem -LiteralPath $api -Recurse -File -Filter '*.mdx' -ErrorAction SilentlyContinue).Count -gt 0)
}

function Test-SamplesContent {
    param([string]$Dir)
    foreach ($sub in @('application', 'watchface', 'workout-extensions')) {
        $p = Join-Path $Dir $sub
        if (-not (Test-Path -LiteralPath $p -PathType Container)) { return $false }
        if (@(Get-ChildItem -LiteralPath $p -Recurse -File -Filter 'app.json' -ErrorAction SilentlyContinue).Count -eq 0) { return $false }
    }
    return $true
}

function Test-RefsReady {
    # 按内容判断（不依赖 git 元数据）：npx skills 复制安装会去掉父 .git。
    # 必须校验真实文件（newAPI 下有 .mdx、samples 三个分类下各有 app.json），
    # 空目录或复制中断的半成品不能视为就绪。
    return ((Test-DocsContent $DocsDir) -and (Test-SamplesContent $SamplesDir))
}

function Get-NormalizedPath([string]$Path) {
    try {
        return [System.IO.Path]::GetFullPath($Path).TrimEnd('\', '/').ToLowerInvariant()
    } catch {
        return $Path.TrimEnd('\', '/').ToLowerInvariant()
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Warn '未找到 git，无法初始化官方参考子模块。'
    exit 2
}

if (Test-RefsReady) {
    Write-Log "官方参考子模块已就绪（$DocsDir、$SamplesDir）。"
    exit 0
}

$inParentRepo = $false
if ((Test-Path -LiteralPath (Join-Path $SkillRoot '.gitmodules')) -and (Test-GitRepo $SkillRoot)) {
    $inParentRepo = $true
}

$defaultDocs = Join-Path $SkillRoot 'references\official-docs\zeppos-docs'
$defaultSamples = Join-Path $SkillRoot 'references\official-samples\zeppos-samples'
$defaultDirs = ((Get-NormalizedPath $DocsDir) -eq (Get-NormalizedPath $defaultDocs)) -and
    ((Get-NormalizedPath $SamplesDir) -eq (Get-NormalizedPath $defaultSamples))

if ($inParentRepo -and $defaultDirs) {
    Write-Log '检测到 Skill 以 git 仓库安装，执行 submodule 初始化（浅克隆）...'
    & git @GitOpts -C $SkillRoot submodule update --init --depth 1 -- `
        references/official-docs/zeppos-docs references/official-samples/zeppos-samples
    if ($LASTEXITCODE -eq 0 -and (Test-RefsReady)) {
        Write-Log '官方参考子模块初始化完成。'
        exit 0
    }
    Write-Warn 'submodule 初始化失败（网络或代理问题），可稍后重试本脚本，或检查网络/代理后运行 scripts/sync-official-docs.ps1。'
    exit 2
}

Write-Log '未检测到父 git 仓库（或目录已自定义），回退到 scripts/sync-official-docs.ps1 直接克隆...'
$syncScript = Join-Path $ScriptDir 'sync-official-docs.ps1'
$shellExe = Join-Path $PSHOME 'pwsh.exe'
if (-not (Test-Path -LiteralPath $shellExe)) { $shellExe = Join-Path $PSHOME 'powershell.exe' }
& $shellExe -NoProfile -ExecutionPolicy Bypass -File $syncScript
if ($LASTEXITCODE -eq 0 -and (Test-RefsReady)) {
    Write-Log '官方参考仓库初始化完成。'
    exit 0
}
Write-Warn '同步脚本执行后参考目录仍不完整，请检查网络/代理后重试。'
exit 2
