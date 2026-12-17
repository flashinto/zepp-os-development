---
name: zepp-os-development
description: Develop, review, or debug Zepp OS apps, watchfaces, workout extensions, settings pages, side services, and app services using the bundled local official Docs and Samples. Use when a task mentions Zepp OS, Zepp mini program, Zeus CLI, app.json, API_LEVEL, @zos/* APIs, ZML, Device App widgets, Canvas, DataWidget, App Service, Side Service, watchface, or compatibility with Amazfit/Zepp watches. Every answer must cite local official sources, check API_LEVEL and runtime environment, and label capability claims SUPPORTED/UNSUPPORTED/PARTIAL/UNVERIFIED.
---

# Zepp OS Development

用本地官方 Docs 与 Samples 作为唯一权威依据，产出可运行的 Zepp OS 代码与可审计的兼容性结论。

## 启动前检查（每次会话首次使用必须执行）

在回答任何 Zepp OS 问题、开始第 1 步之前，先确认官方参考内容已就绪；**不要**在参考目录为空时直接回答或凭记忆作答：

- 就绪判据：`references/official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/` 存在，且 `references/official-samples/zeppos-samples/` 下 `application/`、`watchface/`、`workout-extensions/` 均存在。
- 未就绪（目录为空或缺失）时，**自动运行**初始化脚本并等待完成：
  - Windows：`pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/init-submodules.ps1`
  - Linux / macOS：`bash scripts/init-submodules.sh`
- 脚本幂等：已就绪时直接返回 0，不重复下载；失败时按提示检查网络/代理后重试，仍失败则在回答中明确说明参考库不可用，不得伪造依据。
- 背景：`npx skills add` 安装（尤其旧版 skills CLI 或克隆中断时）或普通 `git clone` 后，两个参考子模块目录可能为空；因此每次首次使用都要做这一步。

## 核心铁律

1. **官方资料是唯一权威依据**。不得从浏览器、Node.js、普通 JS 引擎或其他 OS 的能力推断 Zepp OS 能力；官方未说明的能力一律标 `UNVERIFIED`，不得写成可用。
2. **先判运行环境，再判 API_LEVEL**。同一 API 在 Device App / Settings App / Side Service / App Service / Watchface / Workout Extension 中可用性不同（见 `references/core/javascript-support.md`、`references/core/runtime.md`）。
3. **只按 `API_LEVEL` 判断兼容性**，不得只看 Zepp OS 版本、目录名或设备发布时间；`minVersion` 是运行所需的最低固件 API_LEVEL。
4. **每次能力结论必须四态标记**：`SUPPORTED` / `UNSUPPORTED` / `PARTIAL` / `UNVERIFIED`，并附官方依据（文件相对路径 + 小节/行号）与运行环境。
5. **不编造 API、方法、参数或权限码**。只使用本地 Docs 确认过的签名与示例；示例与当前 Docs 冲突时以当前 API 参考页为准并注明冲突。
6. **官方资料优先级**：本地 Docs（`references/official-docs/zeppos-docs/`）> 本地 Samples（`references/official-samples/zeppos-samples/`）> 官方线上文档（`https://docs.zepp.com`）> 其他可信辅助资料（只作辅助，不得覆盖官方结论）。
7. **不改官方原始文件**。`references/official-docs/` 与 `references/official-samples/` 仅作只读参考，所有结论沉淀到 `references/core/`、`references/lookup-index.md` 与本文件。

## 本地参考库

| 位置 | 用途 |
| --- | --- |
| `references/lookup-index.md` | 第一入口：任务路由（§1）、核心参考导航（§2）、官方目录速查（§3）、25 模块 / 248 个 Device API 的 API_LEVEL 与权限（§4）、权限码速查（§5）、33 个 Samples 的真实功能/文件/导入（§6） |
| `references/core/runtime.md` | 四类运行环境与通信、生命周期/路由、App Service、权限、FS、Storage、`app.json` v3、项目结构 |
| `references/core/api-level.md` | API_LEVEL 规则、`minVersion`、运行时查询、1.0–5.0 能力总表、官方冲突 |
| `references/core/javascript-support.md` | 各环境 JS 能力矩阵、禁用 API、Promise/Timers 官方冲突 |
| `references/core/device-compatibility.md` | 按 API_LEVEL 判定兼容性、设备分布与阈值、屏幕适配 v3、Bip Max 特例 |
| `references/core/device-list.md` / `.json` | 34 款 Zepp OS + 7 款 Non-Zepp OS 官方设备数据 |
| `references/core/canvas.md` | Canvas Widget（3.0）方法/参数/事件、最小示例、旧示例差异 |
| `references/sources.json` | 官方仓库 URL/branch/commit、本地路径、优先级策略、覆盖统计、已知冲突 |
| `references/README.md` | 状态定义、参考库说明、同步/校验脚本用法、测试记录 |
| `scripts/init-submodules.ps1` / `.sh` | 首次使用初始化官方参考子模块（幂等；已就绪时直接返回） |
| `scripts/sync-official-docs.ps1` / `.sh` | 安全同步官方仓库（只 clone/fetch/ff-only，保护本地修改；缺失子模块时自动初始化） |
| `scripts/check-docs-status.ps1` / `.sh` | 只读校验仓库状态、必需文件、JSON、计数与索引覆盖 |

**脚本选择**：Windows 使用 PowerShell 版（`scripts/*.ps1`），Linux / macOS 使用 bash 版（`scripts/*.sh`）；两套功能等价。

**首次使用（子模块初始化）**：`references/official-docs/zeppos-docs/` 与 `references/official-samples/zeppos-samples/` 是指向官方上游的 git submodule。若这两个目录为空或缺失（或 `check-docs-status` 提示未初始化），在开始第 1 步前先运行初始化脚本（Windows：`pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/init-submodules.ps1`；Linux/macOS：`bash scripts/init-submodules.sh`）；也可用 `npx skills add flashinto/zepp-os-development`（新版 CLI 克隆阶段会自动初始化同主机子模块，旧版或网络中断时仍需运行初始化脚本）或 `git clone --recurse-submodules` 安装本 Skill。`sync-official-docs` 在参考目录缺失时也会自动初始化子模块。

## 7 步工作流

### 第 1 步：识别目标

先明确并在回答开头复述关键约束：

- **产物类型**：Device App / Watchface / Workout Extension（`data-widget`）/ Settings App / Side Service / App Service / 自定义键盘。
- **目标设备与固件 `API_LEVEL`**：查 `references/core/device-list.md` 或 `device-list.json`；用户未指定时先问，或明确给出按最低版本设计的假设。
- **配置版本**：新项目用 `configVersion: "v3"` 与 `runtime.apiVersion`（旧示例可能是 v2 或 1.0 顶层结构）。
- **功能需求**：UI/传感器/存储/网络/后台/跨端通信等，映射到 `lookup-index.md` §1 的任务路由。

### 第 2 步：查本地 Docs

- 打开 `references/lookup-index.md` §1 找到对应任务行，再读 §3 的目录入口与 §4 的模块索引。
- 用 `grep`/`read` 阅读 `references/official-docs/zeppos-docs/docs/` 下的原始页面；优先 `guides/framework/`、`guides/best-practice/`、`guides/version-info/`、`reference/app-json.mdx`、`reference/device-app-api/newAPI/`、`reference/app-settings-api/`、`reference/side-service-api/`、`watchface/`。
- 记录每个结论的**相对路径 + 小节/行号**。

### 第 3 步：查本地 Samples

- 先读 `lookup-index.md` §6 确认该 Sample 的**真实功能、配置、导入模块与注意事项**，再打开 `references/official-samples/zeppos-samples/<路径>/app.json` 与关键源码。
- 必须核对：`app.json` 的 `runtime.apiVersion.{minVersion,compatible,target}`、`module`、`permissions`、`targets`；目录名不代表兼容版本（如 `showcase` 是 `minVersion 2.1.0`、`workout-extensions/3.5` 实际 `minVersion 3.6`）。
- 官方 Samples 仅作实现参考；其中旧 API/polyfill/与当前 Docs 冲突的写法（见 §6.4）**不得盲抄**。所有示例使用前替换 `appId`。

### 第 4 步：验证 API

对准备使用的每个 API/配置/权限逐项核对，并写成表：

| 项 | 检查内容 | 依据 |
| --- | --- | --- |
| 模块与导入 | 是否存在于 `newAPI/<module>/`，是否为 ESM `import { ... } from '@zos/*'` | 对应 `.mdx` |
| API_LEVEL | 页面顶部/参数表/方法表标注的版本（字段级版本也看） | 对应 `.mdx` |
| 运行环境 | 该环境是否允许（App Service 限用表、JS Support 环境矩阵、Workout Extension UI 限制） | `runtime.md`、`javascript-support.md` |
| 权限 | 页面 `permission code:` 或示例 `app.json`，写入 `permissions` | 页面/示例 |
| 参数与返回 | 必填/可选、类型、取值范围、事件回调参数 | 对应 `.mdx` |
| 屏幕与形态 | 圆/方/波段、分辨率、`getDeviceInfo()` 实际值、是否在目标设备白名单 | `device-compatibility.md` |

验证结论按四态记录：官方明确支持 → `SUPPORTED`；官方明确不支持/禁止 → `UNSUPPORTED`；官方文档之间有冲突或仅在受限条件下成立 → `PARTIAL`（写清限制与验证要求）；官方未说明、只能从其他平台推测 → `UNVERIFIED`（禁止直接使用）。

### 第 5 步：编写代码

- 只使用第 4 步确认的 API、参数与权限；不编造方法或参数，不引入浏览器/Node API（`window`、`document`、`navigator`、`XMLHttpRequest`、原生 `fetch` 于 Device 端、`require` 等；`fetch` 仅 Side Service 有官方文档）。
- **Device App**：`App({ onCreate() { ... } })` 只在 `app.js` 调用一次；页面用 `Page({ onInit(params), build() { ... }, onDestroy() })`；`onCreate` 不画 UI。新项目 `configVersion: "v3"`，声明 `runtime.apiVersion.{minVersion,compatible,target}`、`targets`、`module` 与 `permissions`。
- **UI**：从 `@zos/ui` 导入 `createWidget` / `widget` / `event`；使用当前文档中的 Widget 名与属性；`px()` 缩放坐标/尺寸/字体，`getDeviceInfo()` 返回的宽高是实际值不要套 `px()`。
- **屏幕适配**：按 `platforms:[{st:"r"},{st:"s"},{st:"b"}]` 与 `[name].[qualifier].layout.js` 组织布局；特殊设备（Bip Max）按 `device-compatibility.md` §4.4 处理。
- **存储/FS**：用 `@zos/storage` 与 `@zos/fs`，不是浏览器 `localStorage`；`/assets` 只读、`/data` 可写；3.0+ 可用 `assets://` / `data://`。
- **后台/跨端**：App Service 遵守限用表（无 UI、禁用全局定时器、高功耗传感器不可用、仅 `@zos/notification` 与用户交互）；Device↔Side 用 ZML（`@zeppos/zml`，非 `@zos/*` 核心模块，按项目版本安装）；Settings↔Side 用 `settingsStorage`；Device↔Settings 不可直接通信。
- **异步**：普通 Device App 不假设原生 `Promise`；全局 `setTimeout`/`setInterval` 标 `PARTIAL` 并写清冲突；App Service 禁用全局定时器，4.0+ 用 `@zos/timer` 的 `createSysTimer`/`stopTimer`。
- **i18n/权限/日志**：`.po` 文件按官方语言目录；需权限的 API 同时写入 `app.json.permissions`；Device 端用 `@zos/utils` 的 `log`，Settings/Side 用 `console.log`。
- **兼容性写法**：当目标固件低于某 API 的 API_LEVEL 时，必须给出替代方案或运行时能力检测；不写“自动降级”假设，除非官方明确提供。

### 第 6 步：兼容性检查

逐项过一遍并输出结果：

- [ ] 目标设备 `Latest API_LEVEL`（`device-list.md`）≥ 项目 `runtime.apiVersion.minVersion`，且 ≥ 所用每个 API 的 API_LEVEL；字段级差异已检查。
- [ ] 当前设备表中有多少款设备满足（5.0 目前 0 款；4.4/4.3 等请对照 `device-compatibility.md` §2.1）。
- [ ] 运行环境限制：App Service 限用表、Workout Extension 绘制/交互限制、Watchface 尺寸与权限、Side Service 仅手机端。
- [ ] JS 能力：Promise/Timers/polyfill、`@zos/timer` 版本、`Buffer` 仅 Device global API。
- [ ] 权限已声明且与示例/文档一致；`appId` 已提示替换。
- [ ] 屏幕形状/分辨率/平台键（`st`/`sr`/`dw`）已覆盖；`platforms` 与 `/assets` 子目录、`targets` 键一致。
- [ ] 未使用旧 API（`hmUI`/`hmSensor`/`hmFS`/`hmSetting` 等 1.0 写法）或旧示例冲突方法（如 Canvas `drawFill`）。
- [ ] 所有 `UNVERIFIED` 项都列出“需在真机/模拟器验证”的具体步骤，不宣称已验证。

### 第 7 步：输出依据

回答必须包含：

1. **结论摘要**：做了什么、面向的环境与最低 API_LEVEL。
2. **兼容性表**：功能/API → API_LEVEL → 运行环境 → 目标设备是否满足 → 状态标记（四态）。
3. **官方依据**：每条结论列出本地相对路径（如 `references/official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CANVAS.mdx` 的对应小节/行号；Sample 路径与 `app.json` 字段）。若引用线上文档，只能作补充且不得覆盖本地结论。
4. **官方冲突与取舍**：若涉及 Promise/Timers、Workout 3.5/3.6、Canvas 示例、目录名与 minVersion 等，明确写出双方依据与保守写法（见 `references/core/api-level.md` §5、`javascript-support.md` §2、`lookup-index.md` §6.4）。
5. **`UNVERIFIED` 清单与验证方法**：例如真机查询 API_LEVEL（Zepp App Device information）、真机日志（Zepp App 开发者模式）、模拟器验证项。

## 状态标记定义

| 标记 | 含义 | 使用要求 |
| --- | --- | --- |
| `SUPPORTED` | 官方 Docs/Samples 明确支持，且 API_LEVEL、权限、运行环境都满足 | 给出依据路径与小节/行号 |
| `UNSUPPORTED` | 官方明确不支持或禁止（含某环境限用表中的 NO） | 引用禁止条款原文 |
| `PARTIAL` | 仅在限定条件/环境/版本下成立，或官方文档间存在冲突 | 写明限制条件、冲突来源与保守写法 |
| `UNVERIFIED` | 官方未说明，或无法从本地官方资料确认 | 禁止当作可用能力写进代码；列出验证方法 |

## 官方冲突处理规则

- **保留冲突原文与双方依据**，不强行用一方覆盖另一方；不隐藏冲突。
- **API 版本/能力以具体 API 参考页顶部与参数表为准**，版本总览页（`new-features-*.md`）只作线索。
- **示例与当前 Docs 冲突时以当前 Docs 为准**，示例只用于理解意图并在索引/回答中标注不可盲抄。
- **官方文档措辞笔误**（如 `app-json.mdx` 的 `minVersion` 表述）以 `compatibility.md` 的语义为准并注明。
- 保守写法：优先完成目标 API_LEVEL 下已验证的功能；冲突能力标 `PARTIAL`/`UNVERIFIED` 并给替代方案与真机验证步骤。

## 常见陷阱（写代码前速查）

- 目录名 ≠ API_LEVEL 保证：`application/2.0/showcase` 实际 `minVersion 2.1.0`；`watchface/3.0/timer` 实际 `minVersion 2.0`；`workout-extensions/3.5/*` 实际 `minVersion 3.6`；`application/4.2/*` 的 `compatible/target` 为 `4.0`。
- `application/3.0/3.0-feature/pages/canvas.js` 是旧写法（`import hmUI`、`drawFill`、`hmUI.event`），当前 `CANVAS.mdx` 用 `import { createWidget, widget, event } from '@zos/ui'`，没有 `drawFill`。
- `application/4.2/t9-keyboard` 直接使用 `Promise` 与 `setTimeout` 且无 polyfill，与 `device/js-support.md` 冲突，不可盲抄。
- `2.0/post-health-data/Server` 是 Node.js/Koa/MongoDB 服务端演示，不是设备 API。
- `2.0/todo-list` 含未注册的 `secondary-widget/index.js`，不代表配置中启用了它。
- 自定义键盘示例 `app.json` 的 `device:os.input.method`、BLE 示例的 `device:os.ble` 不在 API 页 `permission code:` 中，使用前对照示例与指南；不要臆造权限码。
- 设备表 `5.0` 当前 0 款；`getSystemInfo().minAPI` 是运行时 API_LEVEL 查询方式；真机也可在 Zepp App Device information 查看。
- `@zos/timer` 仅 `4.0+`；`LIST_VIEW`、`getRandomValues`、`getDataDiskInfo`、CBOR/buffer 值为 `5.0`；`keyboard` API 为 `4.2`。

## 维护

### 维护（按系统选择脚本）

Windows（PowerShell 7 / 5.1）：

```powershell
# 首次使用 / 子模块为空时：初始化官方参考子模块（幂等，可重复运行）
pwsh -File scripts/init-submodules.ps1
# 同步官方仓库（缺失时自动初始化子模块；只 clone/fetch/merge --ff-only，不 reset、不覆盖本地修改）
pwsh -File scripts/sync-official-docs.ps1
# 只读校验仓库状态、必需文件、JSON、计数与索引覆盖
pwsh -File scripts/check-docs-status.ps1
```

Linux / macOS：

```bash
# 首次使用 / 子模块为空时：初始化官方参考子模块（幂等，可重复运行）
bash scripts/init-submodules.sh
# 同步官方仓库（缺失时自动初始化子模块；只 clone/fetch/merge --ff-only，不 reset、不覆盖本地修改）
bash scripts/sync-official-docs.sh
# 只读校验仓库状态、必需文件、JSON、计数与索引覆盖
bash scripts/check-docs-status.sh
```

同步后若官方 Docs/Samples 的页面或项目数量变化，需重新生成/更新 `references/lookup-index.md`、`references/sources.json` 的 `coverage` 与 commit 信息，并重跑 `check-docs-status`。
