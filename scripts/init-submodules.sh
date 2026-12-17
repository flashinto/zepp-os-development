#!/usr/bin/env bash
# 初始化 / 补齐官方参考子模块（zeppos-docs 与 zeppos-samples）。
#
# 用法：克隆本 Skill 仓库后、首次调用 Skill 时运行一次即可；脚本幂等。
#   - 参考目录已有内容（含 npx skills 复制安装）：直接返回 0。
#   - 若当前目录是本 Skill 的 git 仓库：执行 git submodule update --init --depth 1。
#   - 若是复制安装（没有父 .git 仓库）：回退到 scripts/sync-official-docs.sh 直接浅克隆。
# 安全原则：只做缺失补齐与 submodule 初始化，不 reset、不覆盖已有本地修改。
# 退出码：0 = 两个参考仓库均可用；2 = 初始化失败。
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

DOCS_DIR="${ZEPP_DOCS_DIR:-${SKILL_ROOT}/references/official-docs/zeppos-docs}"
SAMPLES_DIR="${ZEPP_SAMPLES_DIR:-${SKILL_ROOT}/references/official-samples/zeppos-samples}"

# Git for Windows：开启长路径支持（避免深层路径克隆失败），并规避 HTTP/2 与大仓库问题（不写全局配置）。
GIT_OPTS=(-c http.version=HTTP/1.1 -c http.postBuffer=524288000 -c core.longpaths=true)

log() { printf '[init] %s\n' "$*"; }
warn() { printf '[init][注意] %s\n' "$*" >&2; }

is_git_repo() {
  # 注意：不能只看 rev-parse --is-inside-work-tree。npx skills 复制安装后子模块里的 .git
  # 是相对父 .git/modules 的失效 gitdir 指针，rev-parse 会回溯到父目录并返回 false（退出码 0）。
  [ -e "${1}/.git" ] || return 1
  local top dir
  top="$(git -C "$1" rev-parse --show-toplevel 2>/dev/null)" || return 1
  [ -n "$top" ] || return 1
  dir="$(cd "$1" 2>/dev/null && pwd -P)" || return 1
  [ "$(cd "$top" 2>/dev/null && pwd -P)" = "$dir" ]
}

# 按内容判断（不依赖 git 元数据）：npx skills 复制安装会去掉父 .git。
# 必须校验真实文件（newAPI 下有 .mdx、samples 三个分类下各有 app.json），
# 空目录或复制中断的半成品不能视为就绪。
has_docs_content() {
  local api="${1}/docs/reference/device-app-api/newAPI"
  [ -d "$api" ] || return 1
  [ -n "$(find "$api" -type f -name '*.mdx' 2>/dev/null | head -n 1)" ]
}

has_samples_content() {
  local dir="$1" sub
  for sub in application watchface workout-extensions; do
    [ -d "${dir}/${sub}" ] || return 1
    [ -n "$(find "${dir}/${sub}" -type f -name 'app.json' 2>/dev/null | head -n 1)" ] || return 1
  done
  return 0
}

has_refs() {
  has_docs_content "$DOCS_DIR" && has_samples_content "$SAMPLES_DIR"
}

require_git() {
  if ! command -v git >/dev/null 2>&1; then
    warn "未找到 git，无法初始化官方参考子模块。"
    exit 2
  fi
}

main() {
  require_git

  if has_refs; then
    log "官方参考子模块已就绪（${DOCS_DIR}、${SAMPLES_DIR}）。"
    exit 0
  fi

  local in_parent_repo=0
  if [ -f "${SKILL_ROOT}/.gitmodules" ] \
    && git -C "$SKILL_ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    in_parent_repo=1
  fi

  # 只有当引用目录使用默认位置时才走 submodule 初始化；环境变量覆盖目录时交给同步脚本。
  local default_dirs=0
  if [ "$DOCS_DIR" = "${SKILL_ROOT}/references/official-docs/zeppos-docs" ] \
    && [ "$SAMPLES_DIR" = "${SKILL_ROOT}/references/official-samples/zeppos-samples" ]; then
    default_dirs=1
  fi

  if [ "$in_parent_repo" -eq 1 ] && [ "$default_dirs" -eq 1 ]; then
    log "检测到 Skill 以 git 仓库安装，执行 submodule 初始化（浅克隆）..."
    if git "${GIT_OPTS[@]}" -C "$SKILL_ROOT" submodule update --init --depth 1 -- \
      references/official-docs/zeppos-docs references/official-samples/zeppos-samples; then
      if has_refs; then
        log "官方参考子模块初始化完成。"
        exit 0
      fi
      warn "submodule 命令已返回，但参考目录仍不完整。"
    else
      warn "submodule 初始化失败（网络或代理问题）。"
    fi
    warn "可稍后重试本脚本；或检查网络/代理后运行 scripts/sync-official-docs.sh。"
    exit 2
  fi

  log "未检测到父 git 仓库（或目录已自定义），回退到 scripts/sync-official-docs.sh 直接克隆..."
  if bash "${SCRIPT_DIR}/sync-official-docs.sh"; then
    if has_refs; then
      log "官方参考仓库初始化完成。"
      exit 0
    fi
    warn "同步脚本已返回，但参考目录仍不完整。"
  fi
  exit 2
}

main "$@"
