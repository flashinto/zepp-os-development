# zepp-os-development

Zepp OS 开发 Skill（`zepp-os-development`）：基于本地官方 Docs 与 Samples 提供可审计的 Zepp OS 开发、评审与调试能力。入口见 [`SKILL.md`](./SKILL.md)。

## 安装

### 方式 A：`npx skills`（推荐）

```bash
# 全局安装（用户级，所有项目可用）
npx skills@latest add flashinto/zepp-os-development -g -a opencode -y

# 或项目级安装
npx skills add flashinto/zepp-os-development -a opencode -y
```

关于官方 Docs / Samples 子模块：

- `skills` CLI **1.11.0+** 克隆仓库时默认按 `git.submodules: same-host` 策略自动初始化两个 GitHub 子模块，安装后目录里已有完整参考库。
- 旧版 CLI（例如全局安装的 **1.5.7**）不处理子模块，安装后两个参考目录为空。请优先用 `npx skills@latest ...`，或先升级：`npm i -g skills@latest`（`npx skills` 会优先使用本机已安装的全局 CLI，版本旧时不会自动拉最新）。
- 无论哪种情况，**首次调用 Skill 时** `SKILL.md` 的「启动前检查」都会让 Agent 自动运行 `scripts/init-submodules.ps1` / `.sh` 补齐参考库（脚本幂等，已就绪时直接返回 0）。
- 也可以手动运行一次初始化脚本（见方式 B 下方命令）。

更新用 `npx skills@latest update -g`。

### 方式 B：git clone

推荐克隆时直接带子模块（官方 Docs 与 Samples 是指向 `zepp-health` 上游的 git submodule）：

```bash
git clone --recurse-submodules https://github.com/flashinto/zepp-os-development.git
```

如果已经普通克隆，首次使用前运行一次初始化脚本（幂等，可重复运行）：

Windows（PowerShell 5.1+ / 7）：

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/init-submodules.ps1
```

Linux / macOS：

```bash
bash scripts/init-submodules.sh
```

脚本在参考目录缺失时也会被 `sync-official-docs` 自动调用；没有父 `.git` 仓库（例如复制安装）时会回退为直接浅克隆。

## 校验

Windows：

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/check-docs-status.ps1
```

Linux / macOS：

```bash
bash scripts/check-docs-status.sh
```

> 注：`npx skills` 复制安装会去除父 `.git` 与子模块 git 元数据，校验脚本会把「参考内容已就绪但 git 元数据不可用」标记为 `WARN`（非失败），其余检查照常执行。
