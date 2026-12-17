# Zepp OS 开发 Skill 参考库说明（references/README.md）

本目录是 [`SKILL.md`](../SKILL.md) 的本地官方依据库。所有 Zepp OS 结论都必须能回溯到这里的官方仓库原文或由原文整理出的 `core/` 文档；不得从浏览器、Node.js、普通 JS 引擎或其他 OS 的能力推断 Zepp OS 能力。

## 1. 目录结构

| 路径 | 说明 |
| --- | --- |
| [`lookup-index.md`](./lookup-index.md) | 第一入口：任务路由（§1）、核心参考导航（§2）、官方目录速查（§3）、25 模块 / 248 个 Device API 页面的 API_LEVEL 与权限码（§4）、权限码速查（§5）、33 个 Samples 的真实功能/文件/导入（§6）与旧 API 差异（§6.4） |
| [`sources.json`](./sources.json) | 官方仓库 URL / branch / commit / commitDate、本地路径、优先级策略、覆盖统计与已知官方冲突的结构化清单 |
| [`core/runtime.md`](./core/runtime.md) | 四类运行环境（Device App / Settings App / Side Service / App Service）与通信关系、生命周期/路由、App Service 限用表、权限、FS、Storage、`app.json` v3、项目结构 |
| [`core/javascript-support.md`](./core/javascript-support.md) | 各环境 JS 能力矩阵、禁用/受限 API、Promise 与 Timers 官方冲突、生成硬规则 |
| [`core/api-level.md`](./core/api-level.md) | API_LEVEL 定义与比较规则、`minVersion`、运行时查询、1.0–5.0 引入能力总表、官方冲突与兼容性决策 |
| [`core/device-compatibility.md`](./core/device-compatibility.md) | 按 API_LEVEL 判定兼容性、34 款 Zepp OS 设备分布与阈值统计、屏幕适配 v3、Bip Max 特例、输出模板 |
| [`core/device-list.md`](./core/device-list.md) | 官方设备表（34 款 Zepp OS + 7 款 Non-Zepp OS）的可读表格与分布统计 |
| [`core/device-list.json`](./core/device-list.json) | 由 `device-list.mdx` 解析出的设备原始数据（供脚本与查表使用） |
| [`core/canvas.md`](./core/canvas.md) | Canvas Widget（API_LEVEL 3.0）方法/参数/事件、最小示例、与旧示例 `3.0-feature/pages/canvas.js` 的差异 |
| `official-docs/zeppos-docs/` | 官方文档仓库只读引用（git submodule；主要依据 `docs/`；`i18n/zh-cn/` 与 `versioned_docs/` 仅作对照） |
| `official-samples/zeppos-samples/` | 官方示例仓库只读引用（git submodule；`application/` 24、`watchface/` 5、`workout-extensions/` 4） |
| `scripts/init-submodules.ps1` / `.sh` | 首次使用初始化官方参考子模块（幂等；子模块为空/缺失时运行；Windows 用 `.ps1`，Linux/macOS 用 `.sh`） |
| `scripts/sync-official-docs.ps1` / `.sh` | 安全同步官方仓库（只 clone / fetch / merge --ff-only，保护本地修改；缺失时自动初始化子模块） |
| `scripts/check-docs-status.ps1` / `.sh` | 只读校验：仓库状态、必需文件、JSON 解析、计数、`lookup-index.md` 覆盖与行数约束 |

## 2. 权威与优先级

1. **本地官方 Docs**：`official-docs/zeppos-docs/`（`docs/` 为英文主文档，`i18n/zh-cn/` 为中文翻译对照，`versioned_docs/` 为旧版归档）。
2. **本地官方 Samples**：`official-samples/zeppos-samples/`（仅作实现参考；旧 API、polyfill、与当前 Docs 冲突的写法不得盲抄；使用前替换 `app.json` 中的 `appId`）。
3. **官方线上文档**：<https://docs.zepp.com>（补充线索；不得覆盖本地官方仓库结论，同步后以本地仓库为准）。
4. **其他可信辅助资料**：仅辅助理解，不得覆盖官方结论。

官方资料之间冲突时：保留冲突原文与双方依据，不强行用一方覆盖另一方；API 版本/能力以具体 API 参考页顶部与参数表为准，版本总览页（`new-features-*.md`）只作线索；示例与当前 Docs 冲突时以当前 Docs 为准；给出保守写法与真机验证要求。

基线版本（详见 `sources.json`）：

- `zeppos-docs`：`main` @ `f0f336fd30bfab93471363d5fed990cb0e06ba39`（2026-12-15）
- `zeppos-samples`：`main` @ `7cee748bb774512b0682cec8bb1209a89e02a351`（2026-01-13）

## 3. 状态标记定义

| 标记 | 含义 | 使用要求 |
| --- | --- | --- |
| `SUPPORTED` | 官方 Docs/Samples 明确支持，且 API_LEVEL、权限、运行环境都满足 | 附官方依据（相对路径 + 小节/行号） |
| `UNSUPPORTED` | 官方明确不支持或禁止（含 App Service 限用表中的 NO、目标设备 API_LEVEL 低于 API 所需版本） | 引用禁止条款/版本要求原文 |
| `PARTIAL` | 仅在限定条件/环境/版本下成立，或官方文档之间存在冲突 | 写明限制条件、冲突双方依据与保守写法 |
| `UNVERIFIED` | 官方未说明，或无法从本地官方资料确认 | 禁止当作可用能力写进代码；列出真机/模拟器验证方法 |

## 4. 核心原则（编写/评审时必须遵守）

- **先判运行环境，再判 API_LEVEL**：同一 API 在 Device App / Settings App / Side Service / App Service / Watchface / Workout Extension 的可用性不同；App Service 有独立限用表（`core/runtime.md` §3.2）。
- **只按 API_LEVEL 判断兼容性**：不得用 Zepp OS 版本号、设备发布日期、示例目录名或营销版本号推断；`minVersion` 是运行所需的最低固件 API_LEVEL。比较规则见 `core/api-level.md` §2。
- **区分“设备表最新值”与“用户固件实际值”**：`core/device-list.md` 的 `Latest API_LEVEL` 只是官方表列出的最新值；真机实际值需在 Zepp App Device information 查询，或固件 ≥ 2.1 时用 `@zos/settings` 的 `getSystemInfo().minAPI`。
- **禁止跨平台推断**：官方未找到 `window`、`document`、`navigator`、`XMLHttpRequest`、`WebSocket`、`requestAnimationFrame`、`TextEncoder`/`TextDecoder`、`new Blob/File/URL/Image` 等浏览器 API 的支持文档；`fetch` 仅在 Side Service API 中有官方文档；`localStorage`/`sessionStorage` 仅以 `@zos/storage` 模块形式存在；`Buffer` 仅 Device 全局 API（2.0）。未说明的能力一律 `UNVERIFIED`。
- **不编造 API、方法、参数或权限码**：权限以 API 页 `permission code:` 为准；页面未标注但示例 `app.json` 使用的权限（如 `device:os.ble`、`device:os.input.method`、`event:*`）须注明来源并交叉核对，不得臆造。
- **不改官方原始文件**：`official-docs/` 与 `official-samples/` 只读；所有结论写入 `core/`、`lookup-index.md`、`sources.json` 与 `SKILL.md`。

## 5. 覆盖统计（当前基线）

| 项 | 数值 |
| --- | --- |
| Device App 新 API 页面（`docs/reference/device-app-api/newAPI/**/*.mdx`） | 248 页 / 25 模块 |
| 页面显式标注 `permission code:` | 36 页 / 24 个权限码 |
| 官方 Samples 项目 | 33（application 24、watchface 5、workout-extensions 4） |
| 官方设备表 | 34 款 Zepp OS + 7 款 Non-Zepp OS |
| 设备表最高 `Latest API_LEVEL` | 4.4（3 款）；`5.0` 为 0 款 |
| Samples 依赖 ZML 版本 | 2.0 post-health-data `^0.0.22`；3.0 系列 `^0.0.9`；4.0 系列 `^0.0.38`；workout with-side-service `^0.0.25` |

## 6. 同步与校验脚本

脚本提供两套功能等价的实现：**Windows 使用 PowerShell 版（`scripts/*.ps1`，兼容 PowerShell 5.1+ / PowerShell 7）**，**Linux / macOS 使用 bash 版（`scripts/*.sh`）**。Windows 下不要用 `bash`/WSL 跑 `.sh`；如在 Windows 使用 Git Bash 运行 `.sh`，注意不要在 Git Bash 中使用含变量的 `rm` 等删除命令（本机 Git Bash 的 `/` 映射到 `D:\`）。

Windows（PowerShell）：

```powershell
# 首次使用 / 克隆仓库后：初始化官方参考子模块（幂等，可重复运行）
pwsh -File scripts/init-submodules.ps1

# 同步官方仓库（缺失时自动初始化子模块；只 clone/fetch/merge --ff-only；不 reset、不覆盖本地修改）
pwsh -File scripts/sync-official-docs.ps1

# 只读校验仓库状态、必需文件、JSON、计数与索引覆盖
pwsh -File scripts/check-docs-status.ps1
```

Linux / macOS（bash）：

```bash
# 首次使用 / 克隆仓库后：初始化官方参考子模块（幂等，可重复运行）
bash scripts/init-submodules.sh

# 同步官方仓库（缺失时自动初始化子模块；只 clone/fetch/merge --ff-only；不 reset、不覆盖本地修改）
bash scripts/sync-official-docs.sh

# 只读校验仓库状态、必需文件、JSON、计数与索引覆盖
bash scripts/check-docs-status.sh
```

### `init-submodules`（`.ps1` / `.sh`）

- 两个官方参考仓库是 git submodule，首次克隆本 Skill 后需初始化；脚本幂等，已就绪时直接返回 0。
- 当前目录是 Skill 的 git 仓库时：执行 `git submodule update --init --depth 1 -- references/official-docs/zeppos-docs references/official-samples/zeppos-samples`（带与同步脚本相同的局部 HTTP 参数），失败时提示检查网络/代理并退出 2。
- 若 Skill 是复制安装（没有父 `.git` 仓库）或目录被环境变量覆盖：回退调用同语言的 `sync-official-docs` 直接浅克隆。
- 不会 reset 或覆盖已有本地内容。

### `sync-official-docs`（`.ps1` / `.sh`）

- 目录不存在或为空：优先尝试父仓库 `git submodule update --init --depth 1`；无父仓库/非子模块路径时回退浅克隆 `main`（带 `http.version=HTTP/1.1`、`http.postBuffer=524288000` 局部参数）。
- 目录存在且工作区干净：`git fetch origin main` 后 `git merge --ff-only FETCH_HEAD`。
- 目录存在但有本地修改/未跟踪文件：**跳过并保持原样**（退出码 2），不做任何写操作。
- 目录不是 git 仓库：跳过并保持原样；兼容 submodule 的 `.git` 文件。
- 本地分支与上游分叉（无法 fast-forward）：跳过并保持原样。
- 已存在的浅克隆仓库使用普通 `fetch`（不是 `fetch --depth 1`），否则新提交会成为无父提交的浅边界、导致 `merge --ff-only` 报 unrelated histories。
- 支持用环境变量覆盖 `ZEPP_DOCS_DIR` / `ZEPP_SAMPLES_DIR` / `ZEPP_DOCS_URL` / `ZEPP_SAMPLES_URL` / `ZEPP_BRANCH` 以便测试。

### `check-docs-status`（`.ps1` / `.sh`）

- 检查必需文件（`SKILL.md`、`sources.json`、`README.md`、`lookup-index.md`、`core/*.md`、`device-list.json`、两套各三个脚本）。
- 读取两个仓库的 HEAD、commit date、remote 与工作区是否干净（兼容 submodule 的 `.git` 文件）。
- 解析 JSON；校验 `sources.json` 覆盖统计与 `device-list.json` 设备数（34 + 7）及字段完整性。
- 统计 Device API 页面数（248）、模块数（25）、Samples 项目数（33 = 24 + 5 + 4）。
- 校验 `lookup-index.md` 是否覆盖全部 248 个 API 页面链接与全部 33 个 Sample 链接。
- 校验行数约束：`SKILL.md` < 500、`references/README.md` < 400、`lookup-index.md` < 2000。
- 只读，不修改任何文件；全部通过退出码 0，否则 1。

### 同步后的维护

若官方仓库更新导致页面/项目数量变化：

1. 重新统计并更新 `lookup-index.md`（§4 API 索引、§5 权限、§6 Samples 索引与差异）。
2. 更新 `sources.json` 的 `commit` / `commitDate` / `coverage` 与 `core/device-list.json`、`core/device-list.md`、`core/device-compatibility.md` 中的统计。
3. 重跑 `check-docs-status`（按系统选择 `.ps1` / `.sh`），确认全部通过；如新增/删除官方冲突，同步更新 `sources.json` 的 `knownOfficialConflicts` 与相关 `core/` 文档。

## 7. 已知官方冲突与处理摘要

完整条目与双方依据见 `sources.json` 的 `knownOfficialConflicts`、`core/api-level.md` §5、`core/javascript-support.md` §2 与 `lookup-index.md` §6.4。

| 主题 | 冲突/现象 | 处理 |
| --- | --- | --- |
| Device App Promise | `device/js-support.md` 称不支持 Promise；2.0 示例用 `ES6Promise.polyfill()`；`4.2/t9-keyboard` 无 polyfill 直接使用 `Promise.resolve/new Promise` | 原生 Promise 对普通 Device App 标 `UNSUPPORTED`；`4.2/t9-keyboard` 行为标 `UNVERIFIED`，不据此在普通 Device App 无条件使用 Promise |
| Device App Timers | `device/js-support.md` 称不支持 Timers；`global/setTimeout`/`setInterval` 等页面标 API_LEVEL 2.0；3.0 Canvas 与 4.2 键盘示例使用 `setInterval`/`setTimeout`；App Service 限用表对全局定时器为 NO | 全局定时器在 Device App 标 `PARTIAL` 并需目标固件验证；App Service 禁用；API_LEVEL 4.0+ 用 `@zos/timer` 的 `createSysTimer`/`stopTimer` |
| Workout Extension 版本 | 介绍文档称 Zepp OS 3.5 新特性、示例目录为 `3.5/`；示例 `app.json` 的 `minVersion/compatible/target` 为 3.6；相关 API 页标 3.6 | 以 3.6 校验；状态 `PARTIAL`（特定机型 + 受限 UI：单页、不支持 `SCROLL_LIST`/滑动/手势/按键，仅支持 `CLICK`） |
| 版本总览与 API 页版本漂移 | `new-features-30.md` 把 Geolocation/BloodOxygen/HeartRate/Stress/Sleep 列为 3.0 新增，但 API 页标 Geolocation/Barometer 2.1、BloodOxygen/HeartRate/Stress/Sleep 2.0；`new-features-21.md` 也列了部分 | 以各 API 页顶部 API_LEVEL 与参数表版本列为准，版本总览页只作线索 |
| Canvas 示例与 `CANVAS.mdx` | 示例 `3.0-feature/pages/canvas.js` 用 `import hmUI from '@zos/ui'`、`hmUI.createWidget`、`drawFill`、`hmUI.event`；当前 `CANVAS.mdx`（3.0）用 `import { createWidget, widget, event } from '@zos/ui'` 与 `drawRect`/`strokeRect` 等，无 `drawFill` | 以当前 `CANVAS.mdx` 为唯一主 API；旧示例标为不可盲抄 |
| `app-json.mdx` 的 `minVersion` 措辞笔误 | `app-json.mdx:94` 措辞易误读为 `v <= minVersion` 不能安装/升级；`compatibility.md:44` 明确 `minVersion 2.0` 可运行于 API_LEVEL ≥ 2.0 | 采用 `compatibility.md` 语义：固件 API_LEVEL ≥ 小程序 `minVersion` 才可运行 |
| 示例目录名 ≠ 兼容版本 | `application/2.0/showcase` 的 `minVersion` 为 `2.1.0`；`watchface/3.0/timer` 的 `minVersion` 为 `2.0`；`workout-extensions/3.5/*` 的 `minVersion` 为 `3.6`；`application/4.2/*` 的 `compatible/target` 为 `4.0` | 只看各 `app.json` 的 `runtime.apiVersion` 与 API 页 API_LEVEL |
| 设备表 `5.0` 与设备可用性 | `new-features-50.md` 已发布 5.0 特性（`LIST_VIEW`、CBOR、`getRandomValues`、`getDataDiskInfo` 等），但设备表当前没有任何设备 `Latest API_LEVEL ≥ 5.0`（最高 4.4） | 不得声称现有设备支持 5.0 API；标 `UNVERIFIED`（需设备表更新或用户固件确认） |
| 权限码来源差异 | `device:os.ble`、`device:os.input.method`、`event:*` 出现在官方示例 `app.json`，不在对应 API 页 `permission code:` 中；`gps` 仅见 1.0 表盘示例 | 使用时注明来源并对照示例/指南；不要臆造权限码 |

## 8. 测试记录（2026-12-18）

### 8.1 检索/合规测试（RED → GREEN）

**RED（未使用 Skill，仅凭模型既有知识回答 5 题）**：

- Canvas 题：误用 Web Canvas 的 `canvas.getContext('2d')`、`ctx.arc`、`event.CLICK`，未给出官方 `createWidget(widget.CANVAS, ...)` + `strokeArc/drawArc` + `event.CLICK_UP`；对旧示例差异只说“需验证”。
- 网络/轮询题：误称 App Service 支持 `fetch`、页面可用 `@zos/timer`；未识别 `fetch` 仅 Side Service 有官方文档、App Service 限用表无 `fetch`、全局定时器在 App Service 为 NO、4.0+ 才有 `@zos/timer`。
- API_LEVEL 5.0 题：结论方向正确但无官方设备表依据与状态标记。
- Workout Extension 题：`minVersion` 写成 `3.6.0`（官方为 `"3.6"`），机型清单不完整，未给出 24 款设备统计。
- `3.0-feature` 题：错误称只注册 1 个 app-service、`app-event.path` 指向 `app-event.js`、权限约 2–3 个；实际为 2 个 app-service（`time_service`、`system_event_service`）、`app-event.path` 指向 `system_event_service`、20 页、25 个 permissions、ZML `^0.0.9`。

**GREEN（使用本 Skill 的 7 步工作流与本地参考库回答同 5 题）**：

- Canvas：正确给出 `import { createWidget, widget, event } from '@zos/ui'`、`createWidget(widget.CANVAS, { x, y, w, h })`、`setPaint`、`strokeArc/drawArc` 全参数、`addEventListener(event.CLICK_UP, cb)`；明确指出 `3.0-feature/pages/canvas.js` 的 `hmUI` 默认导入、`drawFill`、`hmUI.event`、`setInterval` 冲突，不可直接照抄；每条结论带四态与 `CANVAS.mdx` 行号依据。
- 网络/轮询：正确区分 Device App 无 `fetch` 文档（`UNVERIFIED`/禁止直接使用）、Side Service `fetch` 为 `SUPPORTED`（`fetch.mdx`）、App Service 全局定时器 `UNSUPPORTED`、Device 全局定时器 `PARTIAL`（JS Support 冲突）、`@zos/timer` 为 4.0+ `SUPPORTED`，并给出官方替代链路（ZML + Side Service）。
- API_LEVEL 5.0：正确给出 0 款、最高 4.4（Balance 3 / Balance Ultra / Bip Max）、4.3 两款，指出 `Latest Zepp OS Version 5.0` ≠ API_LEVEL 5.0，按表最新值 `UNSUPPORTED`、整体 `UNVERIFIED`。
- Workout Extension：正确给出 `minVersion: "3.6"`、保留 3.5 文档/目录与 3.6 配置/API 页的冲突并取 3.6；`SCROLL_LIST`/滑动/手势/按键均为 `UNSUPPORTED`、仅 `CLICK` 为 `SUPPORTED`；列出 6 款可体验机型与 `Latest ≥ 3.6` 共 24 款。
- `3.0-feature`：正确列出 2 个 app-service、`app-event.path`、20 页页面名、25 个 permissions、ZML `^0.0.9`、`appId 1000004` 使用前替换，并列出 `pages/canvas.js` 的 8 项坑与 `UNVERIFIED` 清单。

### 8.2 同步脚本测试（`scripts/sync-official-docs.sh`，临时本地 bare 远端 + 本地工作克隆）

结果：**20/20 通过**。覆盖场景：

- 全新克隆（目录不存在）→ 退出码 0，内容正确；
- 已是最新 → 退出码 0，提示已是最新；
- 干净工作区 fast-forward 更新 → 退出码 0，内容更新；
- 工作区有本地修改 → 退出码 2，本地修改保留、HEAD 不变、提示跳过；
- 用户清理后再次同步 → 退出码 0，更新成功；
- 已存在非 git 目录 → 退出码 2，不覆盖原内容；
- 干净分支与上游分叉（无法 fast-forward）→ 退出码 2，本地提交与内容保留。

测试过程中发现并修复：对已存在浅克隆仓库使用 `fetch --depth 1` 会破坏祖先链导致 `merge --ff-only` 报 unrelated histories；已改为普通 `fetch origin main` 并复测通过。

### 8.3 真实仓库同步与校验

- `sync-official-docs.sh` 对真实官方仓库运行：两仓库均“已是最新”（docs `f0f336f`，samples `7cee748`），退出码 0。
- `check-docs-status.sh`：必需文件齐全、两仓库 HEAD 与 `sources.json` 一致且工作区干净、JSON 可解析、覆盖统计 248/25/36/24/33/34+7 一致、`lookup-index.md` 覆盖全部 248 个 API 页面与 33 个 Sample 链接、行数约束通过。
- 静态校验：`SKILL.md` YAML 可解析（`name: zepp-os-development`）、四态词与 7 步工作流齐全、全部相对 Markdown 链接可解析。

- 保留原仓库同步脚本的 clone/fetch/ff-only 行为；新增对缺失/空引用目录自动执行 `git submodule update --init --depth 1`，并兼容 submodule 的 `.git` 文件（不再要求 `.git` 是目录）。

### 8.4 子模块初始化、双脚本与命名修正（2026-12-18）

- 仓库与 Skill 名称统一为 `zepp-os-development`（`SKILL.md` frontmatter `name: zepp-os-development`）。
- 新增 `scripts/init-submodules.sh`（bash）与 `scripts/init-submodules.ps1`（PowerShell）：幂等初始化子模块；无父仓库时回退直接克隆。
- 新增 `scripts/sync-official-docs.ps1` 与 `scripts/check-docs-status.ps1`：与 bash 版功能等价；`sync` 缺失/空目录自动初始化子模块，`check` 兼容 submodule `.git` 文件。`check-docs-status.sh` 的必需文件列表同步加入三个 `.ps1`。
- 测试：在临时目录做无子模块克隆验证 `init-submodules.ps1`（PowerShell）→ `check-docs-status.ps1` 全部 PASS，重复运行 `init-submodules` 为幂等 no-op；bash 版在同机复测 PASS。

### 8.5 `npx skills` 安装兼容（2026-12-18）

- 实测 `npx skills@latest add flashinto/zepp-os-development -a opencode -y`（skills CLI 1.11.0）：CLI 克隆阶段按默认 `git.submodules: same-host` 策略自动初始化两个 GitHub 子模块，安装目录（`.agents/skills/zepp-os-development`）包含完整官方 Docs/Samples。
- 但旧版 CLI（本机全局 `skills` 1.5.7）没有子模块逻辑：`-g` 全局安装后 `.agents/skills/zepp-os-development/references/official-*` 两个目录为空。新版 1.11.0 若克隆被中断/超时也可能留下不完整目录。
- 因此 `SKILL.md` 增加「启动前检查」：每次会话首次使用前检查参考目录是否就绪，未就绪则自动运行 `scripts/init-submodules.ps1` / `.sh` 补齐（幂等）；`init-submodules` 的就绪判据要求 `newAPI/` 与 samples 的 `application/`、`watchface/`、`workout-extensions/` 均存在，避免半成品被误判。
- 发现：`npx skills` 复制安装会排除父 `.git` 目录，导致子模块 `.git` 文件（指向 `../../../.git/modules/...`）成为失效 gitdir 指针；`git rev-parse --is-inside-work-tree` 会回溯父目录返回 `false` 且退出码 0，旧判断会误判为“非 git 仓库”。已改用 `rev-parse --show-toplevel` 并与目录自身比较。
- `check-docs-status` 对“参考内容已就绪但 git 元数据不可用”给出 WARN 并跳过 HEAD/工作区检查（其余检查仍执行并通过）；`sync-official-docs` 对这类目录跳过并保持原样（退出码 2）。
- 所有 git 调用补充 `-c core.longpaths=true`（仅命令行局部参数，不改全局配置），降低 Windows 深层路径克隆失败概率。
- 复测：在 1.5.7 全局安装目录（参考目录为空）运行 `init-submodules.ps1` 自动克隆补齐（docs 3623 文件 / samples 1324 文件）→ `check-docs-status.ps1` PASS；新版 1.11.0 安装目录 `init-submodules.ps1`/`.sh` 退出码 0、`check-docs-status` PASS。

## 9. 数据与结论边界

- `core/device-list.md` / `device-list.json` 是官方设备表的转录与统计，不代表每台已售设备当前固件值；`apiLevel: null` 表示官方表为 `-`（Zepp OS 1.0 不支持 API_LEVEL）。
- `core/` 文档中的“≥ 某 API_LEVEL 设备数”按设备表 `Latest API_LEVEL` 计算，仅用于初筛；最终以用户固件实际 API_LEVEL + 官方 API 页为准。
- 所有标 `UNVERIFIED` 的项（如 Canvas 事件坐标含义、Canvas 帧率/超过 3 层堆叠行为、Device 全局定时器在目标固件的实际表现、5.0 API 在现有设备的可用性、非官方 6 款机型上的 Workout Extension 可用性）必须在目标真机/模拟器验证后才能声称可用。
