#!/usr/bin/env bash
# 同步 / 克隆官方参考仓库（zeppos-docs 与 zeppos-samples）。
#
# 安全原则：
#   - 只做 clone / fetch / merge --ff-only；绝不 reset --hard、绝不 clean、绝不覆盖本地修改。
#   - 工作区不干净（有本地修改/未跟踪文件）时跳过该仓库并提示，不做任何写操作。
#   - 本地分支与上游分叉（无法 fast-forward）时跳过并提示，交给人处理。
#   - 支持通过环境变量覆盖仓库地址与目录，方便测试。
#
# 退出码：0 = 全部已是最新或已更新；2 = 至少一个仓库被跳过/失败（本地已有内容保持原样）。
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

DOCS_DIR="${ZEPP_DOCS_DIR:-${SKILL_ROOT}/references/official-docs/zeppos-docs}"
SAMPLES_DIR="${ZEPP_SAMPLES_DIR:-${SKILL_ROOT}/references/official-samples/zeppos-samples}"
DOCS_URL="${ZEPP_DOCS_URL:-https://github.com/zepp-health/zeppos-docs.git}"
SAMPLES_URL="${ZEPP_SAMPLES_URL:-https://github.com/zepp-health/zeppos-samples.git}"
BRANCH="${ZEPP_BRANCH:-main}"

# Git for Windows：开启长路径支持（避免深层路径克隆失败），并规避 HTTP/2 与大仓库问题（不写全局配置）。
GIT_OPTS=(-c http.version=HTTP/1.1 -c http.postBuffer=524288000 -c core.longpaths=true)

SKIPPED=0
UPDATED=0
FRESH_CLONED=0

log() { printf '[sync] %s\n' "$*"; }
warn() { printf '[sync][注意] %s\n' "$*" >&2; }

require_git() {
  if ! command -v git >/dev/null 2>&1; then
    warn "未找到 git，无法同步官方仓库。"
    exit 2
  fi
}

# 仓库是否为可用 git 工作区（兼容 submodule 的 .git 文件；不能只看 is-inside-work-tree，
# 失效 gitdir 指针会回溯父目录返回 false/退出码 0）。
is_git_repo() {
  [ -e "${1}/.git" ] || return 1
  local top dir
  top="$(git -C "$1" rev-parse --show-toplevel 2>/dev/null)" || return 1
  [ -n "$top" ] || return 1
  dir="$(cd "$1" 2>/dev/null && pwd -P)" || return 1
  [ "$(cd "$top" 2>/dev/null && pwd -P)" = "$dir" ]
}

# 仓库是否处于干净状态（空输出 = 干净）。
is_clean() {
  [ -z "$(git -C "$1" status --porcelain 2>/dev/null)" ]
}

# 目录是否不存在或为空（fresh clone 的 submodule 目录通常是空目录）。
is_absent_or_empty() {
  [ ! -e "$1" ] || { [ -d "$1" ] && [ -z "$(ls -A "$1" 2>/dev/null)" ]; }
}

# 参考目录内容是否就绪（不依赖 git 元数据；空目录/半成品不算就绪）。$1=docs|samples $2=目录
is_content_ready() {
  local kind="$1" dir="$2" api sub
  if [ "$kind" = "docs" ]; then
    api="${dir}/docs/reference/device-app-api/newAPI"
    [ -d "$api" ] || return 1
    [ -n "$(find "$api" -type f -name '*.mdx' 2>/dev/null | head -n 1)" ]
    return $?
  fi
  for sub in application watchface workout-extensions; do
    [ -d "${dir}/${sub}" ] || return 1
    [ -n "$(find "${dir}/${sub}" -type f -name 'app.json' 2>/dev/null | head -n 1)" ] || return 1
  done
  return 0
}

# 将不完整目录改名备份（不删除），输出备份路径。
move_incomplete_aside() {
  local dir="$1" parent leaf backup stamp n
  parent="$(dirname "$dir")"
  leaf="$(basename "$dir")"
  stamp="$(date +%Y%m%d-%H%M%S)"
  backup="${parent}/${leaf}.incomplete-${stamp}"
  n=1
  while [ -e "$backup" ]; do
    backup="${parent}/${leaf}.incomplete-${stamp}-${n}"
    n=$((n + 1))
  done
  if mv "$dir" "$backup" 2>/dev/null; then
    printf '%s\n' "$backup"
    return 0
  fi
  return 1
}

# 尝试用父仓库的 submodule 初始化缺失/空目录。$1=名称 $2=目录
try_submodule_init() {
  local name="$1" dir="$2" rel
  case "$dir" in
    "${SKILL_ROOT}/"*) rel="${dir#"${SKILL_ROOT}/"}" ;;
    *) return 1 ;;
  esac
  [ -f "${SKILL_ROOT}/.gitmodules" ] || return 1
  git -C "$SKILL_ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1 || return 1
  git config -f "${SKILL_ROOT}/.gitmodules" --get-regexp '\.path$' 2>/dev/null \
    | awk '{print $2}' | grep -Fxq "$rel" || return 1
  log "${name}：通过 git submodule 初始化（${rel}）..."
  git "${GIT_OPTS[@]}" -C "$SKILL_ROOT" submodule update --init --depth 1 -- "$rel" || return 1
  is_git_repo "$dir"
}

describe_repo() {
  local dir="$1"
  local head date
  head="$(git -C "$dir" rev-parse --short HEAD 2>/dev/null || echo '?')"
  date="$(git -C "$dir" log -1 --format='%cI' 2>/dev/null || echo '?')"
  printf '%s (%s)' "$head" "$date"
}

# $1=名称 $2=类型(docs|samples) $3=目录 $4=地址
sync_repo() {
  local name="$1" kind="$2" dir="$3" url="$4"

  if is_absent_or_empty "$dir"; then
    if try_submodule_init "$name" "$dir"; then
      FRESH_CLONED=$((FRESH_CLONED + 1))
      log "${name}：子模块初始化完成 $(describe_repo "$dir")"
    else
      log "${name}：目录不存在或为空，开始浅克隆 ${url} (branch: ${BRANCH}) ..."
      mkdir -p "$(dirname "$dir")"
      if git "${GIT_OPTS[@]}" clone --depth 1 --single-branch --branch "$BRANCH" "$url" "$dir"; then
        FRESH_CLONED=$((FRESH_CLONED + 1))
        log "${name}：克隆完成 $(describe_repo "$dir")"
        return 0
      fi
      warn "${name}：克隆失败。若目录被部分创建，请人工检查后删除再重试；本脚本不会清理已有目录。"
      return 1
    fi
  fi

  if ! is_git_repo "$dir"; then
    # npx skills 复制安装会去掉父 .git，子模块里的 .git 是失效 gitdir 指针，git 会回溯父目录。
    if is_content_ready "$kind" "$dir"; then
      warn "${name}：${dir} 参考内容已就绪，但 git 元数据失效（常见于 npx skills 复制安装），跳过同步并保持原样。"
      SKIPPED=$((SKIPPED + 1))
      return 1
    fi
    if [ ! -d "$dir" ]; then
      warn "${name}：${dir} 已存在但不是目录，为避免覆盖本地内容已跳过。"
      SKIPPED=$((SKIPPED + 1))
      return 1
    fi
    # 目录不完整（例如 npx skills 旧版复制中断/半成品）：不删除，改名备份后重新克隆。
    local backup
    backup="$(move_incomplete_aside "$dir")"
    if [ -z "$backup" ]; then
      warn "${name}：${dir} 内容不完整且无法改名备份，请人工检查后删除再重试。"
      SKIPPED=$((SKIPPED + 1))
      return 1
    fi
    warn "${name}：检测到不完整的参考目录，已改名备份到 ${backup}（不会删除），开始重新克隆 ..."
    mkdir -p "$(dirname "$dir")"
    if git "${GIT_OPTS[@]}" clone --depth 1 --single-branch --branch "$BRANCH" "$url" "$dir"; then
      FRESH_CLONED=$((FRESH_CLONED + 1))
      log "${name}：重新克隆完成 $(describe_repo "$dir")"
      return 0
    fi
    warn "${name}：重新克隆失败；原目录保留在 ${backup}。"
    return 1
  fi

  if ! is_clean "$dir"; then
    warn "${name}：工作区有本地修改/未跟踪文件，已跳过同步并保持原样（不会 reset / checkout / clean）。"
    warn "${name}：如确需同步，请先自行提交、暂存或备份这些修改后重新运行。"
    SKIPPED=$((SKIPPED + 1))
    return 1
  fi

  local before
  before="$(git -C "$dir" rev-parse HEAD 2>/dev/null || echo '?')"
  log "${name}：当前 $(describe_repo "$dir")，fetch origin/${BRANCH} ..."

  # 注意：已存在的浅克隆仓库不能再用 fetch --depth 1，否则新提交会变成无父提交的
  # 浅边界，与本地 HEAD 失去祖先关系，merge --ff-only 会报 unrelated histories。
  # 这里用普通 fetch：git 会以本地现有提交为 have 做增量协商，只拉取新提交并保留祖先链。
  if ! git "${GIT_OPTS[@]}" -C "$dir" fetch origin "$BRANCH"; then
    warn "${name}：fetch 失败（网络或远程问题），本地内容保持不变。"
    SKIPPED=$((SKIPPED + 1))
    return 1
  fi

  local remote_head
  remote_head="$(git -C "$dir" rev-parse FETCH_HEAD 2>/dev/null || echo '?')"

  if [ "$before" = "$remote_head" ]; then
    log "${name}：已是最新（${before:0:7}）。"
    return 0
  fi

  # 仅 fast-forward；若本地有分叉提交会失败并保持不动。
  if git -C "$dir" merge --ff-only FETCH_HEAD; then
    UPDATED=$((UPDATED + 1))
    log "${name}：已更新 ${before:0:7} -> ${remote_head:0:7}（$(describe_repo "$dir")）"
    return 0
  fi

  warn "${name}：无法 fast-forward（本地分支与上游分叉），已跳过，本地内容保持不变。"
  SKIPPED=$((SKIPPED + 1))
  return 1
}

main() {
  require_git
  log "Skill 根目录：${SKILL_ROOT}"
  log "Docs 目录：${DOCS_DIR}"
  log "Samples 目录：${SAMPLES_DIR}"
  log "本脚本只执行 clone / fetch / merge --ff-only，不会 reset 或覆盖本地修改。"

  local failed=0
  sync_repo "zeppos-docs" "docs" "$DOCS_DIR" "$DOCS_URL" || failed=1
  sync_repo "zeppos-samples" "samples" "$SAMPLES_DIR" "$SAMPLES_URL" || failed=1

  log "完成：新克隆 ${FRESH_CLONED} 个，更新 ${UPDATED} 个，跳过/失败 ${SKIPPED} 个。"
  if [ "$failed" -ne 0 ]; then
    warn "有仓库未同步（见上）。同步后建议运行 scripts/check-docs-status.sh 并核对索引统计是否变化。"
    exit 2
  fi
  log "同步完成。建议运行 scripts/check-docs-status.sh 校验状态与统计。"
}

main "$@"
