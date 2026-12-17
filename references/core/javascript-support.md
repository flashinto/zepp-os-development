# JavaScript 支持与禁区（javascript-support）

> 官方依据：`references/official-docs/zeppos-docs/docs/guides/framework/device/js-support.md`、`docs/guides/framework/app-settings/js-support.md`、`docs/reference/device-app-api/newAPI/global/*.mdx`、`docs/reference/side-service-api/*.mdx`、`docs/reference/app-json.mdx` 以及 `official-samples/zeppos-samples/` 实际代码。
>
> **核心原则：官方文档是唯一权威。不要用浏览器、Node.js、普通 JS 引擎或其它 OS 的能力推断 Zepp OS 能力。** 每个结论都带状态、运行环境与官方依据。

状态定义：`SUPPORTED`（官方明确支持）/ `UNSUPPORTED`（官方明确不支持或运行环境不存在）/ `PARTIAL`（仅特定模块、环境、权限或版本）/ `UNVERIFIED`（官方资料未说明，禁止假设可用）。

## 1. 逐项能力矩阵（按运行环境）

### 1.1 Device App（手表端 Zepp OS + `@zos/*` API）

官方 `device/js-support.md` 全文仅 20 行，核心两句：

- **Running restrictions**：`For security reasons, dynamic execution of JS code is not allowed in Mini Programs`：`JS code execution using eval is not supported`；`The use of new Function to create functions is not supported`，`except for new Function('return this')`（第 6–12 行）。
- **ECMAScript Support**：`ES6 language features are supported, the following features are not supported: Promise, Generator functions, Timers`（第 14–20 行）。

| 能力 | 状态 | 运行环境 | 官方依据与说明 |
| --- | --- | --- | --- |
| ES6 语言特性（除官方列出的例外） | `SUPPORTED`（官方概览声明） | Device App | `device/js-support.md:14-16` 原文 `ES6 language features are supported`；具体语法如 class/let/const/箭头函数/模板字符串/解构等属于 ES6 语言特性，可用。若使用某具体新语法超出 ES6（ES2017+ 等）官方未声明，标 `UNVERIFIED`，需按运行时验证 |
| `eval` | `UNSUPPORTED` | Device App | `device/js-support.md:8-10`：安全原因不允许动态执行代码 |
| `new Function` | `UNSUPPORTED` | Device App | `device/js-support.md:11-12` |
| `new Function('return this')` | `SUPPORTED`（唯一例外） | Device App | `device/js-support.md:11-12` 明确列出例外；不要用它绕过其它限制 |
| Promise（原生） | `UNSUPPORTED`（官方概览明确列为不支持；见 §2 冲突与反证） | Device App | `device/js-support.md:18`。`official-samples/application/2.0/todo-list` 需导入 `shared/device-polyfill.js` → `import './es6-promise'; ES6Promise.polyfill()` 才使用 Promise 风格（`app.js:1`、`shared/device-polyfill.js:1-2`）。官方 4.2 `t9-keyboard` 示例无 polyfill 却使用 `Promise.resolve()` / `new Promise()`（`data-widget/engine/t9-engine.js:34-37,49`），与概览矛盾，见 §2 |
| Generator functions | `UNSUPPORTED` | Device App | `device/js-support.md:19` |
| Timers（概览中的 Timers） | `UNSUPPORTED`（按概览）；但见 §2 冲突 | Device App | `device/js-support.md:20` 列出 Timers 不支持；但 `global/setTimeout.mdx`、`setInterval.mdx`、`clearTimeout.mdx`、`clearInterval.mdx` 均标 API_LEVEL `2.0` 并提供官方示例，且官方示例 `3.0-feature/pages/canvas.js:238` 用 `setInterval`、`4.2/t9-keyboard` 多处用 `setTimeout`。因此不能把全局定时器当作无条件 `SUPPORTED` 或直接 `UNSUPPORTED`：状态标 `PARTIAL`，见 §2 |
| 全局定时器 API 页面 `setTimeout`/`setInterval`/`clearTimeout`/`clearInterval` | `PARTIAL`（文档标 API_LEVEL `2.0`，与 JS Support 冲突） | Device App | `reference/device-app-api/newAPI/global/setTimeout.mdx` 等 4 页均 `Start from API_LEVEL 2.0`；调用签名 `setTimeout(callback, delay?) => TimeoutID`、`setInterval(callback, delay) => IntervalID`。但 Device JS Support 写 Timers 不支持；且 App Service 限用表明确 `global` Timers 为 NO（`app-service.md:130`）。在 Device App 使用前必须在目标固件/模拟器验证 |
| `@zos/timer` `createSysTimer` / `stopTimer` | `SUPPORTED`（API_LEVEL `4.0`） | Device App Service（系统级定时器） | `reference/device-app-api/newAPI/timer/createSysTimer.mdx`、`stopTimer.mdx`：`Start from API_LEVEL 4.0`；系统级定时器可注册在 Device App Service 中，运行不受手表熄屏影响（文档原文 `runs regardless of watch screen state`）。App Service 中不要用全局定时器，改用此模块 |
| 全局 `Buffer` | `SUPPORTED`（API_LEVEL `2.0`） | Device App | `reference/device-app-api/newAPI/global/Buffer.mdx`：`Start from API_LEVEL 2.0`；原文 `Buffer, Reference Node.js https://nodejs.org/dist/latest-v16.x/docs/api/buffer.html.`，示例 `Buffer.from('Hello Zepp OS')`。这是官方 Device 全局 API；**不表示其它 Node.js API 可用** |
| 全局 `console` | `SUPPORTED`（API_LEVEL `2.0`） | Device App | `reference/device-app-api/newAPI/global/console.mdx`（`2.0`）；Device App 还建议用 `@zos/utils` 的 `log`（`utils/log.mdx`，`2.0`） |
| `fetch` | `UNVERIFIED`（Device App 无官方支持文档）；禁止在 Device App 直接用 | Device App | `fetch` 只在 `reference/side-service-api/fetch.mdx` 作为 Side Service API 记录；Device App 资料未提供 `fetch`。需要联网时用 Side Service `fetch` + BLE/ZML 通信（见 `runtime.md` §2） |
| `require()` / CommonJS `module.exports` | `UNVERIFIED`；不得使用 | Device App | 官方 2.0 新 API 使用 ESM：`import { push } from '@zos/router'`（`guides/version-info/new-api.md`）；文档未声明 CommonJS 支持 |
| `import`/`export` ESM | `SUPPORTED` | Device App | `guides/version-info/new-api.md`：除 Frame Interface 模块外都以 ECMAScript modules 方式引入；`app.js`/`page.js` 示例均用 `import` |
| `window`、`document`、`navigator`、`location`、`HTMLElement` 等浏览器 DOM/BOM 全局 | `UNVERIFIED`（官方无支持文档）；禁止使用 | Device App | 在官方 Docs 未找到支持文档；手表端没有官方文档化的浏览器 DOM/BOM。不要用它做屏幕适配，屏幕适配用 `px()` 与 `app.json` / `layout.js`（见 `runtime.md`、`device-compatibility.md`） |
| `localStorage` / `sessionStorage` 浏览器形式 | `UNSUPPORTED`（无 `window` 全局形式）；同名存储能力见下 | Device App | 官方仅提供 `@zos/storage` 模块（`reference/device-app-api/newAPI/storage/`） |
| `@zos/storage` 的 `localStorage` / `sessionStorage` | `SUPPORTED`（API_LEVEL `2.0`；`localStorage` 需 `device:os.local_storage`） | Device App | `storage/localStorage-instance.mdx`、`sessionStorage-instance.mdx`、`sessionStorage.mdx` 均 `Start from API_LEVEL 2.0`；`localStorage.mdx` 的构造实例为 `3.0`。`localStorage-instance.mdx` 标注 `permission code: device:os.local_storage`。整体「localStorage 名称可用」标 `PARTIAL`：只有 `@zos/storage` 模块形式，不是浏览器全局 |
| `XMLHttpRequest`、`WebSocket`、`EventSource` | `UNVERIFIED`（官方无支持文档）；禁止使用 | Device App | 官方 Docs 未找到支持文档；网络能力见 Side Service `fetch` |
| `requestAnimationFrame` / `cancelAnimationFrame` | `UNVERIFIED`（官方无支持文档）；禁止使用 | Device App | 官方动画能力使用 Widget 动画 API：`reference/device-app-api/newAPI/ui/widgetAnimations.mdx`（API_LEVEL `2.0`）与 Canvas 绘制 |
| `TextEncoder` / `TextDecoder`、`atob`/`btoa` | `UNVERIFIED`（官方无支持文档） | Device App | 官方提供 `@zos/utils` 的 `bufferToString` / `stringToBuffer`（API_LEVEL `4.0`）、`valueToBuffer` / `bufferToValue` / `cborEncode` / `cborDecode`（API_LEVEL `5.0`），以及全局 `Buffer`（`2.0`）；不要假设 Web 编码全局可用 |
| `Blob`、`File`、`FileReader`、`FormData`、`URL`、`URLSearchParams`、`Image`、`fetch` Headers/Request/Response 构造器 | `UNVERIFIED`（官方无支持文档）；禁止使用 | Device App | 官方 Docs 未找到支持文档；图片用 `@zos/ui` 的 `IMG` Widget 或 Canvas `drawImage`（`canvas.md`） |
| `setImmediate`、`queueMicrotask`、`process.nextTick` | `UNVERIFIED`（官方无支持文档）；禁止使用 | Device App | 官方 Docs 未找到支持文档；异步调度不要按 Node.js 推断 |
| Canvas Web API（`<canvas>`、`getContext('2d')`、`CanvasRenderingContext2D`） | `UNSUPPORTED`（官方 Canvas 不是 Web Canvas） | Device App | 官方 Canvas 是 `@zos/ui` 的 `widget.CANVAS` 及自有方法（`CANVAS.mdx`），见 `canvas.md`；没有 `getContext('2d')` 的官方说明 |
| Node.js 模块（`fs`、`path`、`http`、`https`、`crypto`、`buffer`、`events`、`stream`、`os`、`child_process` 等） | `UNVERIFIED`（官方无支持文档）；禁止使用 `require('fs')` 等 | Device App | 官方对应能力是 `@zos/fs`、`@zos/crypto`、`@zos/utils` 等模块；全局 `Buffer` 是唯一引用 Node 文档的官方页面（`global/Buffer.mdx`），不能外推其它 Node 模块 |
| `setTimeout`/`setInterval` 在 App Service | `UNSUPPORTED` | App Service | `docs/guides/framework/device/app-service.md:130` 明确 global 定时器可用性 NO；API_LEVEL 4.0+ 用 `@zos/timer` |
| `eval` / `new Function` 在 App Service | `UNVERIFIED`（App Service 文档未单独声明 JS 支持） | App Service | 手表端小程序模块，保守遵循 Device App 的 JS 限制（禁止动态执行）；先标 `UNVERIFIED`，需要用真机/官方确认 |

### 1.2 Settings App（手机端 Zepp App）

官方 `docs/guides/framework/app-settings/js-support.md`（全文 16 行）：

- `eval` 不支持；`new Function` 不支持，唯一例外 `new Function('return this')`（第 6–12 行）。
- `Support for ES6 language features`（第 14–16 行）。

| 能力 | 状态 | 运行环境 | 依据 |
| --- | --- | --- | --- |
| ES6 语言特性 | `SUPPORTED` | Settings App | `app-settings/js-support.md:14-16` |
| `eval` | `UNSUPPORTED` | Settings App | `app-settings/js-support.md:8-10` |
| `new Function` | `UNSUPPORTED`（例外 `new Function('return this')` 为 `SUPPORTED`） | Settings App | `app-settings/js-support.md:11-12` |
| Promise、Timers、Generator、async/await | `UNVERIFIED`（Settings App 文档未逐项声明；不要直接套用 Device App 的「不支持」或直接假设支持） | Settings App | `app-settings/js-support.md` 仅写 ES6 支持与动态执行限制；官方 1.0/2.0/3.0 `todo-list/setting/index.js` 使用 `console.log`；需要异步/定时行为时优先用 Settings UI 组件事件与 `settingsStorage` 响应式重绘（`app-settings/register.md`） |
| `console.log` | `SUPPORTED` | Settings App | `reference/app-settings-api/global.mdx`；`debug.mdx` 说明 Settings App 用 `console.log` 打印日志 |
| `@zos/*` Device API（如 `@zos/ui`、`@zos/sensor`） | `UNSUPPORTED`（环境隔离） | Settings App | Settings App 运行在手机 Zepp App，只使用 Settings App API（`arc.mdx:16-18`、`app-settings/intro.md`、`reference/app-settings-api/`） |
| `settings.settingsStorage` / `props.settingsStorage` | `SUPPORTED`（Settings App 用 `props.settingsStorage`） | Settings App | `app-settings/register.md:28-29`、`reference/side-service-api/settings-storage.mdx`；`setItem` 等操作触发 `build` 重绘 |
| 浏览器 DOM（`document`/`window` 等） | `UNVERIFIED`（官方无文档）；不得用于 Device App 风格 UI | Settings App | Settings App UI 通过 `RenderFunc` 与 Settings UI 组件（`Button`、`Section` 等）构建；`style` 支持 camelCase 的 CSS 相关属性名（`app-settings/ui-intro.md`），但这不等于可操作浏览器 DOM |

### 1.3 Side Service（手机端 Zepp App）

Side Service 文档未单独给出 JS 支持声明（没有与 `device/js-support.md` 对应的文件）。但官方 API 文档与示例明确使用 `Promise` / `async/await` / 手机端网络能力：

| 能力 | 状态 | 运行环境 | 依据 |
| --- | --- | --- | --- |
| `async` / `await`、`Promise` | `SUPPORTED` | Side Service | 官方 `docs/reference/side-service-api/fetch.mdx` 示例使用 `await fetch(...)`；`image-convert.mdx` 返回 Promise；官方示例 `application/3.0/fetch-api/app-side/index.js`、`4.0/fetch-api/app-side/index.js`、`3.0/download/app-side/*.js`、`2.0/post-health-data/MiniProgram/app-side/index.js` 使用 `async`/`await` |
| `fetch` | `SUPPORTED`（仅 Side Service） | Side Service | `reference/side-service-api/fetch.mdx`：`fetch(url)` 是 GET；传参用单个对象且仅支持 `url`、`method`、`headers`、`body`；`res.body` 在部分机型是 JSON 字符串，需 `typeof res.body === 'string' ? JSON.parse(res.body) : res.body` |
| `settings.settingsStorage` | `SUPPORTED` | Side Service | `reference/side-service-api/settings-storage.mdx`：`setItem/getItem/removeItem/clear/toObject/length`，`addListener('change', cb)` 仅 Side Service 用；与 Settings App 共享同一存储 |
| Messaging（BLE 通信） | `SUPPORTED`（二进制消息） | Side Service | `reference/side-service-api/messaging.mdx`；官方示例 `shared/message-side.js` 用 ZML 封装；文档示例里的 `Buffer` 是 polyfill，不是自动全局 |
| `downloadFile` / `transferFile` / `image.convert` | `SUPPORTED`（Side Service API） | Side Service | `reference/side-service-api/download-file.mdx`、`transfer-file.mdx`、`image-convert.mdx`；官方示例 `application/3.0/download/app-side/` 使用 `@zeppos/zml` 与这三个模块（`fetch-module.js`、`file-download-module.js`、`file-transfer-module.js`、`image-convert-module.js`） |
| `console.log` | `SUPPORTED` | Side Service | `reference/side-service-api/global.mdx`；`debug.mdx` 说明 Side Service 用 `console.log` |
| `eval` / `new Function` | `UNVERIFIED`（Side Service 文档未声明） | Side Service | 官方没有 Side Service 的 JS 限制说明；不要为了动态执行代码依赖它，保守做法与 Device/Settings 一样避免 `eval`/`new Function` |
| `window` / `document` / `XMLHttpRequest` / `WebSocket` / `require` 等 | `UNVERIFIED`（官方无文档）；禁止在示例中假设可用 | Side Service | Side Service 官方能力清单为 Messaging、Fetch、Settings Storage、Download File、Transfer File、Image Convert（`side-service/intro.md`、`reference/side-service-api/`） |

> 注意：官方 `fetch.mdx` 首句提到「`fetch()` 用法可参考 MDN Fetch API」，但同时明确：带参数时**行为与标准 Fetch API 不同**，所有参数在一个对象中且只支持 `url`/`method`/`headers`/`body`，响应的 `body` 还可能需 `JSON.parse`。不要直接照抄浏览器 `fetch(url, options)` 两参数形式或 Response 方法。状态：`PARTIAL`（仅类似 Fetch，不是标准浏览器 Fetch 全量行为）。

### 1.4 App Service / Watchface / Workout Extension

| 能力/环境 | 状态 | 说明与依据 |
| --- | --- | --- |
| App Service 的 globals 定时器 | `UNSUPPORTED` | `app-service.md:124-143` 限用表；用 `@zos/timer`（API_LEVEL `4.0`） |
| App Service 的 UI / 高功耗传感器 / `mst*` BLE | `UNSUPPORTED`（按限用表）或未列 `UNVERIFIED` | 见 `runtime.md` §3.2 完整表；仅用限用表 YES 的能力 |
| App Service 的 ECMAScript 限制（eval/new Function/Promise/Generator） | `UNVERIFIED`（无专门 JS Support 文档） | 保守按 Device App 限制处理；需真机验证 |
| Watchface（1.0 旧 API vs 2.0+） | `PARTIAL` | 1.0 示例（`watchface/1.0/*`）走旧 `hm*` API；`watchface/3.0/timer` 用 `@zos/app`、`@zos/ui`、`@zos/utils` 且 `minVersion: 2.0`；新表盘按官方 `docs/watchface/` 与 `docs/reference/device-app-api/newAPI/` 可用模块写，不要混用旧 API |
| Workout Extension（`data-widget`）JS 环境 | `PARTIAL` | 官方 `guides/workout-extension/quick-start.mdx:133-145`：绘制区域限于屏幕边界；仅单页、不支持长页滚动；不支持滑动、不支持手势监听、不支持按键响应；支持 `CLICK` 事件；`SCROLL_LIST`、`VIEW_CONTAINER`、`PAGE_INDICATOR`、`SCROLL_BAR` 等滑动/堆叠布局 Widget 不支持；API 限制适用于该环境 |

## 2. 官方文档冲突重点：Promise 与 Timers

### 2.1 Promise

- 官方明确规定：Device App 的 ECMAScript 支持中**不支持 Promise**（`device/js-support.md:14-20`）。
- 官方 2.0 示例证明需要 polyfill：`official-samples/application/2.0/todo-list/app.js:1` 导入 `./shared/device-polyfill`；`shared/device-polyfill.js:1-2` 为 `import './es6-promise'; ES6Promise.polyfill()`；同目录存在 `shared/es6-promise.js`。
- **反证/待确认**：官方最新示例 `application/4.2/t9-keyboard`（`minVersion: 4.2`，无 Promise polyfill 导入）在 `data-widget/engine/t9-engine.js:34-37,49` 使用 `Promise.resolve()`、`new Promise(...)`、`.then` 风格，并且在 `data-widget/index.js`、`engine/t9-engine.js` 大量使用 `setTimeout`。
- 结论与写法建议：
  - **Device App 原生 Promise：`UNSUPPORTED`（官方 JS Support 明确列出）**。
  - 对 API_LEVEL `4.2+` 的 `t9-keyboard` 示例行为：`UNVERIFIED`，可能是新固件/特定运行环境（`data-widget` 自定义键盘）差异，但官方 JS Support 文档没有更新说明；**不得据此在普通 Device App 代码里无条件使用原生 Promise**。
  - 需要 Promise 风格时：遵循旧官方示例做法，引入项目内 `es6-promise`/polyfill（注意打包体积与兼容性），或使用回调风格；并在目标固件验证；不要把 `async/await` 当 Device App 必备能力（`async/await` 依赖 Promise，按 Promise 同样处理，标 `UNVERIFIED`/保守不用）。
  - Side Service 与 Device App 是不同运行环境：Side Service 用 `async/await`/Promise 是 `SUPPORTED`（官方示例），不要因 Device 限制而在 Side Service 误删 `async/await`，反之亦然。

### 2.2 Timers

- 官方明确规定：Device App ECMAScript 支持中**不支持 Timers**（`device/js-support.md:20`）。
- 但官方 API 参考存在 4 个全局定时器页面，均标 **API_LEVEL `2.0`**：`reference/device-app-api/newAPI/global/setTimeout.mdx`、`setInterval.mdx`、`clearTimeout.mdx`、`clearInterval.mdx`，带完整类型签名与示例。
- 官方示例实际使用：`application/3.0/3.0-feature/pages/canvas.js:238` 使用 `setInterval(timerCB, 100)` 做 Canvas 动画；`application/4.2/t9-keyboard` 多处使用 `setTimeout`（含 `0ms` 分片与预测定时器）；`3.0-feature` 示例的 `minVersion` 为 `3.0`，`t9-keyboard` 为 `4.2`。
- App Service 限用表明确 `global` 定时器相关接口可用性 **NO**（`app-service.md:130`）。
- 结论与写法建议：
  - 全局 `setTimeout`/`setInterval` 在 Device App：**`PARTIAL`** —— 文档标 API_LEVEL 2.0 且示例在用，但 JS Support 概览明确说不支持 Timers，二者矛盾，官方未解释。不要把它当作跨所有固件保证可用的能力；在目标固件/模拟器验证，并提供非定时器降级（如页面生命周期/事件驱动/动画 API）。
  - App Service：**`UNSUPPORTED`**；API_LEVEL `4.0+` 用 `@zos/timer` 的 `createSysTimer`/`stopTimer`（系统级、熄屏仍运行）。
  - 不要在 Side Service 中假设依赖 Device 的定时器限制；Side Service 文档没有 Timers 限制说明，但也没有单独保证，按 `UNVERIFIED` 保守处理（可用事件/网络回调就不依赖定时器）。
  - `clearTimeout`/`clearInterval` 页面同为 `2.0`，随上面冲突一起标 `PARTIAL`（Device App，需验证）。

## 3. 生成代码的硬规则（与 SKILL.md 联动）

1. **只用官方确认 API**：每个 API 都能在 `references/official-docs/zeppos-docs/docs/reference/` 找到页面并核对导出名、参数、返回值、API_LEVEL、权限。
2. **禁止随意引入浏览器/Node API**：不写 `window`、`document`、`navigator`、`XMLHttpRequest`、`WebSocket`、`requestAnimationFrame`、`getContext('2d')`、`require('fs')`、`process`、Node `fs`/`http`/`crypto` 等；`Buffer` 仅因有官方 `global/Buffer.mdx` 才可用（API_LEVEL 2.0）。
3. **不要写 `eval`/`new Function`**：仅 `new Function('return this')` 是官方例外。
4. **网络只在 Side Service**：Device App 通过 BLE/ZML 请求 Side Service，由 Side Service 调 `fetch`。
5. **不忽略 API_LEVEL / 运行环境 / 屏幕形状与分辨率**：用 `px()`、`app.json` `platforms`/`designWidth`、`layout.js` 适配；具体见 `device-compatibility.md`。
6. **不编造方法参数**：参数表标 Required/Default/API_LEVEL；不确定就标 `UNVERIFIED` 并去查原文，不猜。
7. **状态标注**：每个能力结论写 `SUPPORTED`/`UNSUPPORTED`/`PARTIAL`/`UNVERIFIED`，附环境 + API_LEVEL + 官方相对路径依据。
8. **遇到官方冲突**：保留冲突，不强行用一方覆盖另一方；给出保守写法与验证要求（如 Promise/Timers）。

## 4. 快速检查（写代码时可直接对照）

- [ ] Device App 中没有 `window`/`document`/`fetch`/Node 模块/`getContext('2d')`/`eval`/`new Function`（除 `new Function('return this')`）。
- [ ] 没把 Side Service 的 `async/await` 复制到 Device App 而不处理 Promise 限制；没把 Device App 的单例 `localStorage` 当成浏览器 `window.localStorage`。
- [ ] 定时器代码标为 `PARTIAL`/需验证；App Service 中只使用 `@zos/timer`（若 API_LEVEL ≥ 4.0）。
- [ ] 每个 `@zos/*` import 都能在本地 Docs 的 `newAPI` 目录找到对应页面。
