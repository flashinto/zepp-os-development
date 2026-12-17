#requires -Version 5.1
<#
.SYNOPSIS
校验本 Skill 的官方参考仓库状态、必需文件、JSON 数据与索引统计。Windows PowerShell 版本。

.DESCRIPTION
只读检查：不修改任何项目文件，不执行 git 写操作（仅临时写入自建脚本文件用于 Python 深度校验）。
退出码：0 = 全部检查通过；1 = 存在缺失或校验失败。
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Continue'
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }

$ScriptDir = $PSScriptRoot
$SkillRoot = Split-Path -Parent $ScriptDir

$DocsDir = if ($env:ZEPP_DOCS_DIR) { $env:ZEPP_DOCS_DIR } else { Join-Path $SkillRoot 'references\official-docs\zeppos-docs' }
$SamplesDir = if ($env:ZEPP_SAMPLES_DIR) { $env:ZEPP_SAMPLES_DIR } else { Join-Path $SkillRoot 'references\official-samples\zeppos-samples' }

$script:Failures = 0
$script:Warnings = 0

function Write-Ok([string]$Message) { Write-Host "[ OK ] $Message" }
function Write-Fail([string]$Message) { $script:Failures++; Write-Host "[FAIL] $Message" }
function Write-Warn([string]$Message) { $script:Warnings++; Write-Host "[WARN] $Message" }

function Get-NormalizedPath([string]$Path) {
    try {
        return [System.IO.Path]::GetFullPath($Path).TrimEnd('\', '/').ToLowerInvariant()
    } catch {
        return $Path.TrimEnd('\', '/').ToLowerInvariant()
    }
}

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

function Get-LineCount {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) { return $null }
    return @([System.IO.File]::ReadAllLines($Path)).Count
}

# 查找 Python 3（用于 JSON 解析与索引一致性深度检查）。
$PythonBin = $null
foreach ($cand in @('python', 'python3', 'py')) {
    if (-not (Get-Command $cand -ErrorAction SilentlyContinue)) { continue }
    & $cand -c 'import sys; sys.exit(0 if sys.version_info[0] == 3 else 1)' 2>$null
    if ($LASTEXITCODE -eq 0) { $PythonBin = $cand; break }
}

Write-Host '==== 1. Skill 必需文件 ===='
$requiredFiles = @(
    'SKILL.md',
    'references/sources.json',
    'references/README.md',
    'references/lookup-index.md',
    'references/core/runtime.md',
    'references/core/javascript-support.md',
    'references/core/api-level.md',
    'references/core/device-compatibility.md',
    'references/core/device-list.md',
    'references/core/device-list.json',
    'references/core/canvas.md',
    'scripts/init-submodules.sh',
    'scripts/sync-official-docs.sh',
    'scripts/check-docs-status.sh',
    'scripts/init-submodules.ps1',
    'scripts/sync-official-docs.ps1',
    'scripts/check-docs-status.ps1'
)
foreach ($rel in $requiredFiles) {
    if (Test-Path -LiteralPath (Join-Path $SkillRoot $rel) -PathType Leaf) {
        Write-Ok "存在 $rel"
    } else {
        Write-Fail "缺失 $rel"
    }
}

Write-Host ''
Write-Host '==== 2. 官方仓库状态 ===='
function Test-RepoStatus {
    param([string]$Name, [string]$Dir, [string]$Marker)
    if (-not (Test-Path -LiteralPath $Dir -PathType Container)) {
        Write-Fail "$Name 目录不存在：$Dir（运行 scripts/init-submodules.ps1 初始化，或 scripts/sync-official-docs.ps1 克隆）"
        return
    }
    if (-not (Test-GitRepo $Dir)) {
        if ($Name -eq 'zeppos-docs') {
            $api = Join-Path $Dir 'docs\reference\device-app-api\newAPI'
            $ready = (Test-Path -LiteralPath $api -PathType Container) -and (@(Get-ChildItem -LiteralPath $api -Recurse -File -Filter '*.mdx' -ErrorAction SilentlyContinue).Count -gt 0)
        } else {
            $ready = $true
            foreach ($sub in @('application', 'watchface', 'workout-extensions')) {
                $p = Join-Path $Dir $sub
                if (-not (Test-Path -LiteralPath $p -PathType Container) -or (@(Get-ChildItem -LiteralPath $p -Recurse -File -Filter 'app.json' -ErrorAction SilentlyContinue).Count -eq 0)) { $ready = $false }
            }
        }
        if ($ready) {
            Write-Warn "$Name 参考内容已就绪，但不是可用 git 仓库（常见于 npx skills 复制安装，子模块 git 元数据随父仓库被去除）；跳过 HEAD/工作区检查。"
            return
        }
        Write-Fail "$Name 参考内容不完整（子模块未初始化或复制中断）：$Dir（运行 scripts/init-submodules.ps1 补齐）"
        return
    }
    $head = (& git -C $Dir rev-parse HEAD 2>$null) -join ''
    $date = (& git -C $Dir log -1 --format=%cI 2>$null) -join ''
    $remote = (& git -C $Dir rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>$null) -join ''
    $url = (& git -C $Dir remote get-url origin 2>$null) -join ''
    $dirtyLines = @(& git -C $Dir status --porcelain 2>$null)
    $dirty = ($dirtyLines -join '; ').Trim()
    if (-not $head) {
        Write-Fail "$Name 无法读取 HEAD"
        return
    }
    Write-Ok "$Name HEAD $head ($date)"
    $remoteShown = if ($remote) { $remote } else { '<未跟踪/浅克隆无 upstream>' }
    $urlShown = if ($url) { $url } else { '<未设置>' }
    Write-Host "       远程 origin: $urlShown   上游: $remoteShown"
    if ($dirty) {
        Write-Warn "$Name 工作区不干净（$dirty），请确认是预期的本地修改。"
    } else {
        Write-Ok "$Name 工作区干净"
    }
}
Test-RepoStatus 'zeppos-docs' $DocsDir 'docs\reference\device-app-api\newAPI'
Test-RepoStatus 'zeppos-samples' $SamplesDir 'application'

Write-Host ''
Write-Host '==== 3. 文件计数与 JSON / 索引一致性 ===='

function Invoke-PythonScript {
    param([string]$Code, [string[]]$Arguments)
    $tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("opencode-zepp-check-" + [Guid]::NewGuid().ToString("N")); New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null; $tmp = Join-Path $tmpDir "check.py"
    try {
        [System.IO.File]::WriteAllText($tmp, $Code, (New-Object System.Text.UTF8Encoding($false)))
        $oldEnc = $env:PYTHONIOENCODING
        $env:PYTHONIOENCODING = 'utf-8'
        try {
            & $PythonBin $tmp @Arguments | Out-Host
            return $LASTEXITCODE
        } finally {
            if ($null -eq $oldEnc) { Remove-Item Env:PYTHONIOENCODING -ErrorAction SilentlyContinue } else { $env:PYTHONIOENCODING = $oldEnc }
        }
    } finally {
        Remove-Item -LiteralPath $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}

if (-not $PythonBin) {
    Write-Warn '未找到 Python 3，跳过 JSON 解析与索引一致性深度检查；仅做 PowerShell 计数。'
    $apiPath = Join-Path $DocsDir 'docs\reference\device-app-api\newAPI'
    $apiCount = 0
    if (Test-Path -LiteralPath $apiPath) {
        $apiCount = @(Get-ChildItem -LiteralPath $apiPath -Recurse -File -Filter '*.mdx' -ErrorAction SilentlyContinue).Count
    }
    if ($apiCount -eq 248) { Write-Ok "Device API 页面数 = $apiCount" } else { Write-Fail "Device API 页面数 = $apiCount（期望 248）" }
    $sampleCount = 0
    foreach ($sub in @('application', 'watchface', 'workout-extensions')) {
        $base = Join-Path $SamplesDir $sub
        if (Test-Path -LiteralPath $base) {
            $sampleCount += @(Get-ChildItem -LiteralPath $base -Recurse -File -Filter 'app.json' -ErrorAction SilentlyContinue).Count
        }
    }
    if ($sampleCount -eq 33) { Write-Ok "Samples 项目数 = $sampleCount" } else { Write-Fail "Samples 项目数 = $sampleCount（期望 33）" }
} else {
    $deepPy = @'
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
docs = Path(sys.argv[2])
samples = Path(sys.argv[3])
failures = 0
warnings = 0


def ok(msg):
    print(f"[ OK ] {msg}")


def fail(msg):
    global failures
    failures += 1
    print(f"[FAIL] {msg}")


def warn(msg):
    global warnings
    warnings += 1
    print(f"[WARN] {msg}")


# --- JSON 解析 ---
data = {}
for rel in ("references/sources.json", "references/core/device-list.json"):
    p = root / rel
    try:
        data[rel] = json.loads(p.read_text(encoding="utf-8-sig"))
        ok(f"{rel} 可解析为 JSON")
    except Exception as exc:  # noqa: BLE001
        data[rel] = None
        fail(f"{rel} JSON 解析失败：{exc}")

# --- sources.json ---
src = data.get("references/sources.json")
if isinstance(src, dict):
    sources = {s.get("id"): s for s in src.get("sources", []) if isinstance(s, dict)}
    for sid in ("official-docs", "official-samples"):
        s = sources.get(sid)
        if not s:
            fail(f"sources.json 缺少 source: {sid}")
            continue
        if not s.get("url") or not s.get("commit") or not s.get("branch"):
            fail(f"sources.json source {sid} 缺少 url/branch/commit")
        else:
            ok(f"sources.json {sid}: branch={s['branch']} commit={s['commit'][:12]}")
        local = root / "references" / s.get("localPath", "")
        if not local.exists():
            fail(f"sources.json {sid} localPath 不存在：{s.get('localPath')}")
    cov = src.get("coverage", {})
    expect_cov = {
        "deviceApiPages": 248,
        "deviceApiModules": 25,
        "apiPagesWithPermissionCode": 36,
        "distinctPermissionCodes": 24,
        "samplesTotal": 33,
        "samplesApplication": 24,
        "samplesWatchface": 5,
        "samplesWorkoutExtensions": 4,
        "devicesZeppOs": 34,
        "devicesNonZeppOs": 7,
    }
    for key, val in expect_cov.items():
        if cov.get(key) != val:
            fail(f"sources.json coverage.{key}={cov.get(key)}（期望 {val}）")
    if all(cov.get(k) == v for k, v in expect_cov.items()):
        ok("sources.json coverage 统计与基线一致（248/25/36/24/33/34+7）")
else:
    fail("sources.json 顶层不是对象")

# --- device-list.json ---
dl = data.get("references/core/device-list.json")
if isinstance(dl, dict):
    devices = dl.get("devices")
    non_zepp = dl.get("nonZeppOsDevices")
    if not isinstance(devices, list) or not isinstance(non_zepp, list):
        fail("device-list.json 缺少 devices / nonZeppOsDevices 数组")
    else:
        if len(devices) != 34 or len(non_zepp) != 7:
            fail(f"device-list.json 设备数异常：Zepp OS={len(devices)}，Non-Zepp OS={len(non_zepp)}（期望 34 + 7）")
        else:
            ok("device-list.json 设备数：Zepp OS 34 + Non-Zepp OS 7")
        required_fields = ("name", "deviceSources", "screenShape", "resolution")
        bad = [d.get("name") for d in devices + non_zepp if not all(k in d for k in required_fields)]
        if bad:
            fail(f"device-list.json 部分设备缺少字段 {required_fields}：{bad[:5]}")
        else:
            ok("device-list.json 所有设备均含 name/deviceSources/screenShape/resolution")
        with_api = [d for d in devices if d.get("apiLevel") is not None]
        v1 = [d for d in devices if d.get("zeppOsVersion") == "1.0"]
        if len(with_api) + len(v1) != 34:
            warn(f"device-list.json 中 apiLevel 非空 {len(with_api)} 款 + Zepp OS 1.0 {len(v1)} 款 != 34，请复核")
        else:
            ok(f"device-list.json API_LEVEL 分布自洽：非空 {len(with_api)} 款，1.0（apiLevel=null）{len(v1)} 款")
else:
    fail("device-list.json 顶层不是对象")

# --- 官方 Docs 计数 ---
api_base = docs / "docs/reference/device-app-api/newAPI"
if not api_base.is_dir():
    fail(f"缺少 Device API 目录：{api_base}")
    api_pages = []
else:
    api_pages = sorted(p.relative_to(api_base).as_posix() for p in api_base.rglob("*.mdx"))
    mods = sorted({p.split("/")[0] for p in api_pages})
    if len(api_pages) != 248:
        fail(f"Device API 页面数 = {len(api_pages)}（期望 248）")
    else:
        ok("Device API 页面数 = 248")
    if len(mods) != 25:
        fail(f"Device API 模块数 = {len(mods)}（期望 25）")
    else:
        ok("Device API 模块数 = 25")

# --- 官方 Samples 计数（以 app.json 为项目标识） ---
sample_roots = [samples / "application", samples / "watchface", samples / "workout-extensions"]
sample_projects = []
for base in sample_roots:
    if base.is_dir():
        for p in sorted(base.rglob("app.json")):
            sample_projects.append(p.parent.relative_to(samples).as_posix())
app_n = sum(1 for s in sample_projects if s.startswith("application/"))
wf_n = sum(1 for s in sample_projects if s.startswith("watchface/"))
we_n = sum(1 for s in sample_projects if s.startswith("workout-extensions/"))
if len(sample_projects) != 33 or (app_n, wf_n, we_n) != (24, 5, 4):
    fail(f"Samples 项目数异常：total={len(sample_projects)} application={app_n} watchface={wf_n} workout={we_n}（期望 33/24/5/4）")
else:
    ok("Samples 项目数：33（application 24 + watchface 5 + workout-extensions 4）")

# --- lookup-index.md 覆盖检查 ---
idx = root / "references/lookup-index.md"
if idx.is_file():
    text = idx.read_text(encoding="utf-8")
    missing_api = [r for r in api_pages if f"newAPI/{r}" not in text]
    if missing_api:
        fail(f"lookup-index.md 漏列 {len(missing_api)} 个 Device API 页面，例如：{missing_api[:5]}")
    else:
        ok(f"lookup-index.md 覆盖全部 {len(api_pages)} 个 Device API 页面链接")
    missing_samples = [s for s in sample_projects if f"official-samples/zeppos-samples/{s}" not in text]
    if missing_samples:
        fail(f"lookup-index.md 漏列 {len(missing_samples)} 个 Sample 链接，例如：{missing_samples[:5]}")
    else:
        ok(f"lookup-index.md 覆盖全部 {len(sample_projects)} 个 Sample 链接")
    for kw in ("SUPPORTED", "UNSUPPORTED", "PARTIAL", "UNVERIFIED"):
        if kw not in text:
            warn(f"lookup-index.md 未出现状态词 {kw}")

sys.exit(1 if failures else 0)
'@
    $pyStatus = Invoke-PythonScript -Code $deepPy -Arguments @($SkillRoot, $DocsDir, $SamplesDir)
    if ($pyStatus -ne 0) { $script:Failures++ }
}

Write-Host ''
Write-Host '==== 4. 行数约束（SKILL.md 与 references 说明） ===='
if (-not $PythonBin) {
    $limits = @(
        @('SKILL.md', 500),
        @('references/README.md', 400),
        @('references/lookup-index.md', 2000)
    )
    foreach ($item in $limits) {
        $lines = Get-LineCount (Join-Path $SkillRoot $item[0])
        if ($null -ne $lines -and $lines -lt [int]$item[1]) {
            Write-Ok "$($item[0]) = $lines 行（< $($item[1])）"
        } else {
            Write-Fail "$($item[0]) 行数检查失败：$(if ($null -eq $lines) { '缺失' } else { $lines })"
        }
    }
} else {
    $linePy = @'
import sys
from pathlib import Path

root = Path(sys.argv[1])
failures = 0
for rel, limit in (("SKILL.md", 500), ("references/README.md", 400), ("references/lookup-index.md", 2000)):
    p = root / rel
    if not p.is_file():
        print(f"[FAIL] 缺失 {rel}")
        failures += 1
        continue
    n = len(p.read_text(encoding="utf-8").splitlines())
    if n >= limit:
        print(f"[FAIL] {rel} = {n} 行（要求 < {limit}）")
        failures += 1
    else:
        print(f"[ OK ] {rel} = {n} 行（< {limit}）")
sys.exit(1 if failures else 0)
'@
    $lineStatus = Invoke-PythonScript -Code $linePy -Arguments @($SkillRoot)
    if ($lineStatus -ne 0) { $script:Failures++ }
}

Write-Host ''
Write-Host '==== 汇总 ===='
Write-Host "失败项：$($script:Failures)，警告项：$($script:Warnings)"
if ($script:Failures -ne 0) {
    Write-Host '结果：FAIL'
    exit 1
}
Write-Host '结果：PASS'
exit 0
