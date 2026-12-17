# zepp-os-development

Zepp OS 开发 Skill（`zepp-os-development`）：基于本地官方 Docs 与 Samples 提供可审计的 Zepp OS 开发、评审与调试能力。入口见 [`SKILL.md`](./SKILL.md)。

## 安装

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
