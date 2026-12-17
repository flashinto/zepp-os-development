# zepp-os-development

Zepp OS 开发 Skill（`zepp-os-development`）：基于本地官方 Docs 与 Samples 提供可审计的 Zepp OS 开发、评审与调试能力。入口见 [`SKILL.md`](./SKILL.md)。

## 安装

### 方式 A：`npx skills`（推荐）

```bash
# 全局安装（用户级，所有项目可用）
npx skills add flashinto/zepp-os-development -g -a opencode -y

# 或项目级安装
npx skills add flashinto/zepp-os-development -a opencode -y
```

`skills` CLI 克隆仓库时默认会初始化同主机（GitHub）子模块，安装后的技能目录已包含官方 Docs 与 Samples；若安装时网络失败导致参考目录为空，首次使用前运行初始化脚本（见下）。更新用 `npx skills update -g`。

### 方式 B：git clone

推荐克隆时直接带子模块（官方 Docs 与 Samples 是指向 `zepp-health` 上游的 git submodule）：

```bash
git clone --recurse-submodules https://github.com/flashinto/zepp-os-development.git
```

如果已经普通克隆，首次使用前运行一次初始化脚本（幂等，可重复运行）：

Windows（PowerShell 5.1+ / 7）：

```powershell
pwsh -File scripts/init-submodules.ps1
```

Linux / macOS：

```bash
bash scripts/init-submodules.sh
```

脚本在参考目录缺失时也会被 `sync-official-docs` 自动调用；没有父 `.git` 仓库（例如复制安装）时会回退为直接浅克隆。

## 校验

Windows：

```powershell
pwsh -File scripts/check-docs-status.ps1
```

Linux / macOS：

```bash
bash scripts/check-docs-status.sh
```

> 注：`npx skills` 复制安装会去除父 `.git` 与子模块 git 元数据，校验脚本会把「参考内容已就绪但 git 元数据不可用」标记为 `WARN`（非失败），其余检查照常执行。
