#!/usr/bin/env bash
# 校验本 Skill 的官方参考仓库状态、必需文件、JSON 数据与索引统计。
# 只读检查：不修改任何文件，不执行 git 写操作。
# 退出码：0 = 全部检查通过；1 = 存在缺失或校验失败。
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

DOCS_DIR="${ZEPP_DOCS_DIR:-${SKILL_ROOT}/references/official-docs/zeppos-docs}"
SAMPLES_DIR="${ZEPP_SAMPLES_DIR:-${SKILL_ROOT}/references/official-samples/zeppos-samples}"

FAILURES=0
WARNINGS=0

ok() { printf '[ OK ] %s\n' "$*"; }
fail() { printf '[FAIL] %s\n' "$*"; FAILURES=$((FAILURES + 1)); }
warn() { printf '[WARN] %s\n' "$*"; WARNINGS=$((WARNINGS + 1)); }

# 允许通过 ZEPP_SKIP_DOCS_LINKS=1 跳过 Python 深度检查（仅做基础检查）。
PYTHON_BIN=""
for cand in python python3 py; do
  if command -v "$cand" >/dev/null 2>&1 && "$cand" -c 'import sys; sys.exit(0 if sys.version_info[0] == 3 else 1)' >/dev/null 2>&1; then
    PYTHON_BIN="$cand"
    break
  fi
done

echo "==== 1. Skill 必需文件 ===="
REQUIRED_FILES=(
  "SKILL.md"
  "references/sources.json"
  "references/README.md"
  "references/lookup-index.md"
  "references/core/runtime.md"
  "references/core/javascript-support.md"
  "references/core/api-level.md"
  "references/core/device-compatibility.md"
  "references/core/device-list.md"
  "references/core/device-list.json"
  "references/core/canvas.md"
  "scripts/init-submodules.sh"
  "scripts/sync-official-docs.sh"
  "scripts/check-docs-status.sh"
  "scripts/init-submodules.ps1"
  "scripts/sync-official-docs.ps1"
  "scripts/check-docs-status.ps1"
)
for rel in "${REQUIRED_FILES[@]}"; do
  if [ -f "${SKILL_ROOT}/${rel}" ]; then
    ok "存在 ${rel}"
  else
    fail "缺失 ${rel}"
  fi
done

echo
# 仓库是否为可用 git 工作区（兼容 submodule 的 .git 文件；失效 gitdir 指针会回溯父目录）。
is_git_repo() {
  [ -e "${1}/.git" ] || return 1
  local top dir
  top="$(git -C "$1" rev-parse --show-toplevel 2>/dev/null)" || return 1
  [ -n "$top" ] || return 1
  dir="$(cd "$1" 2>/dev/null && pwd -P)" || return 1
  [ "$(cd "$top" 2>/dev/null && pwd -P)" = "$dir" ]
}

echo "==== 2. 官方仓库状态 ===="
# $1=名称 $2=目录 $3=内容标记子路径（用于识别 npx skills 复制安装）
check_repo() {
  local name="$1" dir="$2" marker="$3"
  if [ ! -d "$dir" ]; then
    fail "${name} 目录不存在：${dir}（运行 scripts/init-submodules.sh 初始化，或 scripts/sync-official-docs.sh 克隆）"
    return
  fi
  if ! is_git_repo "$dir"; then
    if [ "$name" = "zeppos-docs" ]; then
      local api="${dir}/docs/reference/device-app-api/newAPI"
      if [ -d "$api" ] && [ -n "$(find "$api" -type f -name '*.mdx' 2>/dev/null | head -n 1)" ]; then
        warn "${name} 参考内容已就绪，但不是可用 git 仓库（常见于 npx skills 复制安装，子模块 git 元数据随父仓库被去除）；跳过 HEAD/工作区检查。"
        return
      fi
    else
      local ready=1 sub
      for sub in application watchface workout-extensions; do
        if [ ! -d "${dir}/${sub}" ] || [ -z "$(find "${dir}/${sub}" -type f -name 'app.json' 2>/dev/null | head -n 1)" ]; then
          ready=0
        fi
      done
      if [ "$ready" -eq 1 ]; then
        warn "${name} 参考内容已就绪，但不是可用 git 仓库（常见于 npx skills 复制安装，子模块 git 元数据随父仓库被去除）；跳过 HEAD/工作区检查。"
        return
      fi
    fi
    fail "${name} 参考内容不完整（子模块未初始化或复制中断）：${dir}（运行 scripts/init-submodules.sh 补齐）"
    return
  fi
  local head date remote url dirty
  head="$(git -C "$dir" rev-parse HEAD 2>/dev/null || echo '')"
  date="$(git -C "$dir" log -1 --format='%cI' 2>/dev/null || echo '')"
  remote="$(git -C "$dir" rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>/dev/null || echo '')"
  url="$(git -C "$dir" remote get-url origin 2>/dev/null || echo '')"
  dirty="$(git -C "$dir" status --porcelain 2>/dev/null || echo 'ERROR')"
  if [ -z "$head" ]; then
    fail "${name} 无法读取 HEAD"
    return
  fi
  ok "${name} HEAD ${head} (${date})"
  echo "       远程 origin: ${url:-<未设置>}   上游: ${remote:-<未跟踪/浅克隆无 upstream>}"
  if [ -n "$dirty" ]; then
    warn "${name} 工作区不干净（${dirty//$'\n'/; }），请确认是预期的本地修改。"
  else
    ok "${name} 工作区干净"
  fi
}
check_repo "zeppos-docs" "$DOCS_DIR" "docs/reference/device-app-api/newAPI"
check_repo "zeppos-samples" "$SAMPLES_DIR" "application"

echo
echo "==== 3. 文件计数与 JSON / 索引一致性 ===="
if [ -z "$PYTHON_BIN" ]; then
  warn "未找到 Python 3，跳过 JSON 解析与索引一致性深度检查；仅做 shell 计数。"
  api_count="$(find "${DOCS_DIR}/docs/reference/device-app-api/newAPI" -type f -name '*.mdx' 2>/dev/null | wc -l | tr -d ' ')"
  [ "$api_count" = "248" ] && ok "Device API 页面数 = ${api_count}" || fail "Device API 页面数 = ${api_count}（期望 248）"
  sample_count="$(find "${SAMPLES_DIR}/application" "${SAMPLES_DIR}/watchface" "${SAMPLES_DIR}/workout-extensions" -type f -name 'app.json' 2>/dev/null | wc -l | tr -d ' ')"
  [ "$sample_count" = "33" ] && ok "Samples 项目数 = ${sample_count}" || fail "Samples 项目数 = ${sample_count}（期望 33）"
else
  PYTHONIOENCODING=utf-8 "$PYTHON_BIN" - "$SKILL_ROOT" "$DOCS_DIR" "$SAMPLES_DIR" <<'PY'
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
PY
  py_status=$?
  if [ "$py_status" -ne 0 ]; then
    FAILURES=$((FAILURES + 1))
  fi
fi

echo
echo "==== 4. 行数约束（SKILL.md 与 references 说明） ===="
if [ -z "$PYTHON_BIN" ]; then
  lines="$(wc -l < "${SKILL_ROOT}/SKILL.md" 2>/dev/null | tr -d ' ')"
  [ -n "$lines" ] && [ "$lines" -lt 500 ] && ok "SKILL.md = ${lines} 行（< 500）" || fail "SKILL.md 行数检查失败：${lines:-缺失}"
else
  PYTHONIOENCODING=utf-8 "$PYTHON_BIN" - "$SKILL_ROOT" <<'PY'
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
PY
  if [ $? -ne 0 ]; then
    FAILURES=$((FAILURES + 1))
  fi
fi

echo
echo "==== 汇总 ===="
echo "失败项：${FAILURES}，警告项：${WARNINGS}"
if [ "$FAILURES" -ne 0 ]; then
  echo "结果：FAIL"
  exit 1
fi
echo "结果：PASS"
exit 0
