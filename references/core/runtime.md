# 运行环境与架构（runtime）

> 权威依据均为本地官方仓库 `references/official-docs/zeppos-docs/`（HEAD `f0f336f`，2026-12-15）。本文件只整理官方已写明的事实；未写明的能力不要按浏览器/Node.js/普通 JS 推断。
>
> 状态标记：`SUPPORTED` 官方明确支持且给出用法；`UNSUPPORTED` 官方明确不支持；`PARTIAL` 仅部分支持/仅特定模块或环境；`UNVERIFIED` 官方资料未说明，禁止假设可用。每条后附环境（Device App / Settings App / Side Service / App Service / Watchface / Workout Extension）与官方相对路径依据。

## 1. 四类核心运行环境

官方总体架构：`docs/guides/architecture/arc.mdx`（第 10–21 行）；App Service：`docs/guides/framework/device/app-service.md`。

| 运行环境 | 实际位置 | UI | 官方能力 | 状态 | 依据 |
| --- | --- | --- | --- | --- | --- |
| Device App | 手表端 Zepp OS | 有（Widget API 绘制） | 调用 `@zos/*` 设备 API：UI、传感器、路由、文件系统、存储、BLE 等 | `SUPPORTED`（Device App；按各 API 的 API_LEVEL） | `arc.mdx:12-15`、`framework/device/intro.md`、`reference/device-app-api/newAPI/` |
| Settings App | 手机端 Zepp App | 有（`RenderFunc` 渲染） | 仅 Settings App API（`AppSettingsPage`、`settingsStorage`、Settings UI 组件） | `SUPPORTED`（Settings App） | `arc.mdx:16-18`、`framework/app-settings/intro.md`、`framework/app-settings/register.md` |
| Side Service | 手机端 Zepp App | 无 | Side Service API：BLE Messaging、`fetch`、`settingsStorage`、文件下载/传输、图片转换 | `SUPPORTED`（Side Service） | `arc.mdx:19-21`、`framework/side-service/intro.md`、`reference/side-service-api/` |
| App Service | 手表端 Zepp OS，无 UI，退出页面后仍可运行 | 无 | 受限制的 `@zos/*` 子集，详见 §4 | `SUPPORTED`（App Service，API_LEVEL `3.0`） | `framework/device/app-service.md:10-14,124-147` |
| Watchface | 手表端表盘 | 有（表盘渲染） | 表盘项目，`appType: "watchface"`；示例分 1.0 旧 API 与 2.0+ 模块 API | `SUPPORTED`（Watchface 项目；旧 API 仅维护） | `reference/app-json.mdx:41,170,255-265`、`watchface/watchface-quick-start.mdx`、`official-samples/watchface/` |
| Workout Extension | 手表端运动扩展（`data-widget` 模块） | 有（受限 UI） | 作为 Workout 系统应用插件运行，API_LEVEL `3.6` 起（文档标 3.5 引入，示例 `minVersion` 为 `3.6`） | `PARTIAL`（仅特定设备与受限 UI） | `guides/workout-extension/intro.mdx`、`quick-start.mdx:133-145`、`samples/workout-extensions/3.5/*/app.json` |

补充：

- Watchface 项目与 Workout Extension 属于不同项目形态，不要套用 Device App 的 `module.page` / `Page()` 结构；其 `module`、`targets`、`platforms` 配置以官方 `app.json` 文档与对应示例为准。
- Settings App 与 Side Service **不在手表上运行**，不能调用 `@zos/*` 设备模块；Device App 也不能直接使用 `fetch` 或 `settingsStorage`（见 §2、`javascript-support.md`）。
- `fetch` 状态：Side Service `SUPPORTED`（`reference/side-service-api/fetch.mdx`）；Device App `UNVERIFIED`（官方 Device App API 文档未提供 `fetch`，网络请求必须走 Side Service，再通过 BLE 与 Device App 通信）。

## 2. 通信关系

依据：`docs/guides/architecture/arc.mdx:23-70`、`docs/guides/best-practice/bluetooth-communication.mdx`、`docs/reference/device-app-api/newAPI/ble/`、`docs/reference/side-service-api/`。

| 通信对 | 官方方式 | 状态 | 说明与依据 |
| --- | --- | --- | --- |
| Device App ↔ Side Service | BLE；官方推荐 ZML | `SUPPORTED`（需 `device:os.ble` 权限，见 BLE API） | 底层 BLE API 只能操作二进制数据；ZML 封装后 Device 端用 `this.request` / `onRequest`，Side 端用 `this.call` / `onCall`（`arc.mdx:25-35`）。设备端可用 `@zos/ble` 的 `send`/`addListener`（API_LEVEL `2.0`）或 `mst*` 主模式 API（`3.0`）；Side 端用 Messaging API（`messaging.mdx`）。通信库依赖文件见 `docs/guides/best-practice/bluetooth-communication.mdx`：`/shared/message.js`、`/shared/message-side.js` |
| Settings App ↔ Side Service | `settingsStorage`（同一份存储） | `SUPPORTED` | Settings App 用 `props.settingsStorage.setItem` 写；Side Service 用 `settings.settingsStorage.addListener('change', cb)` 监听；Side Service `setItem` 后 Settings App 自动重跑 `build` 重绘（`arc.mdx:38-56`、`reference/side-service-api/settings-storage.mdx`） |
| Device App ↔ Settings App | 不能直接通信 | `UNSUPPORTED` | 官方 caution：`Direct communication between "Device App" and "Settings App" is not possible and requires a "Side Service".`（`arc.mdx:64-66`） |
| Side Service ↔ 第三方服务器 | `fetch` | `SUPPORTED`（仅 Side Service） | `fetch` 是 Side Service API（`reference/side-service-api/fetch.mdx`）。`fetch(url)` 为 GET；带参数时必须传单个对象且只支持 `url`/`method`/`headers`/`body`；`res.body` 在部分机型为 JSON 字符串，官方建议 `typeof res.body === 'string' ? JSON.parse(res.body) : res.body` |
| Device App ↔ 第三方服务器 | 无官方 Device App 直连网络 API | `UNVERIFIED` | 官方网络示例 `official-samples/application/3.0/fetch-api` 由 `app-side/index.js` 调 `fetch`，再经 ZML 回传设备；不要在 Device App 直接写 `fetch` |

Side Service 其它 API（全部 `SUPPORTED`，运行环境 Side Service，依据 `reference/side-service-api/`）：

- `messaging.mdx`：Side Service 与 Device App 的 BLE 消息，仅二进制；官方示例中的 `Buffer` 是 polyfill，不是自动可用。
- `download-file.mdx`、`transfer-file.mdx`、`image-convert.mdx`：API_LEVEL 3.0 Side Service 增强能力；示例见 `application/3.0/download`；Side Service 端文件下载/图片转换返回 Promise（官方示例用 `async/await`）。
- `global.mdx`：`console.log`。
- ZML 是官方 GitHub 工具库（`https://github.com/zepp-health/zml`），不属于 `@zos/*` 核心模块；示例依赖版本见 `lookup-index.md` 的 Samples 索引。

## 3. 生命周期与状态管理

### 3.1 Device App

依据：`docs/guides/framework/device/life-cycle.md`、`app.md`、`page.mdx`、`router.md`、`docs/guides/best-practice/cross-page-communications.mdx`。

| 生命周期/API | 官方行为 | 状态 | 依据 |
| --- | --- | --- | --- |
| `App({ onCreate, onDestroy, globalData })` | 每个项目在 `app.js` 调用一次注册；`onCreate` 初始化全局数据，**不能在这里绘制 UI** | `SUPPORTED`（Device App，API_LEVEL `2.0`） | `life-cycle.md:12-14,24-26`、`app.md:6-25`、`global/App.mdx` |
| `Page({ onInit, build, onDestroy })` | 每页在对应 JS 用 `Page` 注册，并必须在 `app.json` 的 `targets.*.module.page.pages` 配置路径；`onInit(params)` 初始化，`build()` 绘制 UI，`onDestroy()` 销毁 | `SUPPORTED`（Device App，`2.0`） | `page.mdx:10-34`、`life-cycle.md:15-23`、`global/Page.mdx` |
| `getApp()._options.globalData` | 读取/修改全局 App 数据，适合 `back` 返回时把 B 页数据带回 A 页 | `SUPPORTED`（Device App，`2.0`） | `cross-page-communications.mdx:43-74`、`app.md:24-25` |
| `getCurrentPage()._options.state` | 访问当前页 `state` | `SUPPORTED`（Device App，`2.0`） | `page.mdx:18-34` |
| `push` 生命周期顺序 | pageA `onDestroy` → pageB `onInit` → pageB `build` | `SUPPORTED`（Device App） | `router.md:13-21` |
| `back` 生命周期顺序 | pageB `onDestroy` → pageA `onInit` → pageA `build` | `SUPPORTED`（Device App） | `router.md:23-27` |
| 跨页传参 | `push({ url, params })`，下一页 `onInit(params)` 取到字符串参数；跨页回传用 `getApp()._options.globalData`；也可用 `@zos/storage` 的 `sessionStorage` | `SUPPORTED`（Device App） | `cross-page-communications.mdx:14-90` |
| `back` 直接传参 | 官方说明 `back` 不支持参数传递 | `UNSUPPORTED` | `cross-page-communications.mdx:41` |
| 路由 API | `push`/`replace`/`back`/`exit`/`home`/`launchApp` 等 `@zos/router`（多数 `2.0`；`checkSystemApp` `3.0`；`getAppIdByName` `3.6`） | `SUPPORTED`（Device App，按各 API API_LEVEL） | `reference/device-app-api/newAPI/router/`、`router.md:6-11` |
| SecondaryWidget / Shortcut 生命周期 | 在 Page 生命周期基础上增加 `onResume`、`onPause` | `SUPPORTED`（设备需表列 SecondaryWidget 支持） | `life-cycle.md:28-30`、`framework/device/secondary-widget.md` |

### 3.2 App Service

依据：`docs/guides/framework/device/app-service.md`、`docs/reference/device-app-api/newAPI/global/AppService.mdx`、`app-service/*.mdx`、`docs/guides/framework/device/system-event.md`、`system-notification.md`。

- 注册：每个 App Service 文件必须且只能调用一次 `AppService(option)`，可带 `state`、`onInit`、`onDestroy` 等（`global/AppService.mdx`）；API_LEVEL `3.0`。
- 两种使用方式（`app-service.md:16-42`）：
  - **单次执行（Single Execution）**：由 `@zos/alarm`、`@zos/notification` 或 System Event 唤起；代码执行完即退出；系统限制执行时间为 **600ms**（`app-service.md:159-161`）；唤醒单次执行无权限限制（`:151-153`）。`SUPPORTED`（API_LEVEL `3.0`）。
  - **持续运行（Continuous Running）**：Device App 调用 `@zos/app-service` 的 `start` 启动；退出 Device App UI 后仍运行，设备重启后随系统重启继续运行，直到主动调用 `exit` 或触发系统限制（`app-service.md:34-42`）；系统同一时刻只保证 **一个** App Service 实例（`:159-163`）；需要 `device:os.bg_service` 权限，并在代码中用 `@zos/app` 的 `queryPermission`/`requestPermission` 查询和申请，用户拒绝则无法持续运行（`:62-73,151-157`）。`SUPPORTED`（API_LEVEL `3.0`，需权限）。
- 配置：`app.json` 的 `targets.*.module.app-service.services` 列出服务文件路径（`app-service.md:48-73`；`reference/app-json.mdx:173`）。System Event 还需 `module.app-event`（`app-json.mdx:174`；示例 `application/3.0/3.0-feature/app.json`）。
- App Service 无 UI，唯一与用户视图交互方式是 `@zos/notification`（`app-service.md:145-147`）。UI Widgets 不可用（下表）。
- 官方 App Service API 限用表（原文 `app-service.md:124-143`，逐项转录，环境均为 App Service）：

| API/模块 | 可用性 | 状态 | 说明 |
| --- | --- | --- | --- |
| `global` 定时器（如 `setTimeout`） | NO | `UNSUPPORTED`（App Service） | 定时器相关接口不可用；API_LEVEL `4.0` 另有 `@zos/timer` 的 `createSysTimer`/`stopTimer` 用于 App Service 且不受熄屏影响（`reference/device-app-api/newAPI/timer/`） |
| `@zos/ui` 全部 | NO | `UNSUPPORTED`（App Service） | 无 Device App UI |
| `@zos/sensor` 高功耗传感器 `Accelerometer`、`Geolocation`、`Gyroscope` | NO | `UNSUPPORTED`（App Service） | 不可用高功耗接口 |
| `@zos/sensor` 其他传感器（如 `HeartRate`） | YES | `SUPPORTED`（App Service） | 按模块各自 API_LEVEL |
| `@zos/app-service`、`@zos/notification` 全部 | YES | `SUPPORTED`（App Service，`3.0`） | 需对应权限 |
| `@zos/app`、`@zos/settings`、`@zos/display`、`@zos/device`、`@zos/user` 中名称以 `get` 开头的 API | YES | `SUPPORTED`（App Service，按各自 API_LEVEL） | 其他非 `get*` API 未在表中列 YES，标 `UNVERIFIED` |
| `@zos/media` 音频播放相关 API | YES | `SUPPORTED`（App Service，`3.0`） | 录音等未列出的能力在 App Service 标 `UNVERIFIED` |
| `@zos/ble` 除名称以 `mst` 开头之外的 API | YES | `SUPPORTED`（App Service，按 API_LEVEL） | `mst*` 在 App Service `UNVERIFIED`/不可假设 |
| `@zos/fs` 文件写入相关 API | YES，仅熄屏或 AOD 显示模式 | `PARTIAL`（App Service） | 仅熄屏/AOD 时可用 |

### 3.3 Settings App

依据：`docs/guides/framework/app-settings/register.md`、`intro.md`、`ui-intro.md`、`docs/reference/app-settings-api/`。

- 注册：`AppSettingsPage({ state?, build(props) { return RenderFunc } })`；**只有 `build` 一个生命周期**，构造调用后立即执行（`register.md:6-24`）。
- `build` 返回 `RenderFunc`，由 Settings UI 组件函数绘制；当 `settingsStorage` 数据变化时自动重新执行 `build` 重绘（`register.md:26-29`）。
- 数据更新/与 Side Service 通信：`props.settingsStorage`（`register.md:28`；`settings-storage.mdx`）。
- UI 组件：Auth/Button/Image/Link/Section/Select/Slider/Text/TextImageRow/TextInput/Toast/Toggle/View（见 `reference/app-settings-api/ui/`）；部分组件支持 `style`，属性名为 camelCase 的 CSS 相关属性（`ui-intro.md`）。这些是 Settings App 组件，不是 Device App 的 `@zos/ui` Widget。
- Settings App 不属于 Device App，不能调用 `@zos/*` API；状态 `UNVERIFIED`/`UNSUPPORTED` 按环境隔离处理。
- 日志（`docs/guides/best-practice/debug.mdx`）：Device App 建议用 `@zos/utils` 的 `log`；Settings App 与 Side Service 用 `console.log`（`reference/side-service-api/global.mdx`、`app-settings-api/global.mdx`）；模拟器可在各自 Console 查看；真机日志需用 Zepp App 开发者模式查看（`guides/tools/zepp-app.mdx`）。

### 3.4 Side Service

依据：`docs/guides/framework/side-service/register.md`、`intro.md`、`docs/reference/side-service-api/`。

- 注册：`AppSideService({ onInit, onRun, onDestroy })`（`register.md:6-22`）。
- 无 UI；可调用 Side Service API（Messaging、Fetch、Settings Storage、Download File、Transfer File、Image Convert）与手机端存储（`intro.md:6-12`）。
- Side Service 文档未给出独立的 ECMAScript 支持声明；官方 Fetch 示例使用 `async/await` 与 `Promise`（`application/3.0/fetch-api/app-side/index.js`、`4.0/fetch-api/app-side/index.js`、`post-health-data` `app-side/index.js`），官方 Image Convert 返回 Promise（`image-convert.mdx`）。因此 Side Service 中 `async/await`/Promise：`SUPPORTED`（Side Service，依据官方示例与 API 文档）；不要把它外推到 Device App。

## 4. 权限

依据：`docs/guides/framework/device/permission.md`、`docs/reference/app-json.mdx:113-121`、各 API 文档的 `permission code:` 标注。

- 机制：Zepp OS 2.0 引入 API 权限控制；安装时弹窗请求用户同意，同意后才安装成功（`permission.md:10`，状态 `SUPPORTED`）。
- 用法：API 文档标注 `permission code`（如 `data:user.info`），必须在 `app.json` 的 `permissions` 数组写入对应权限码；未写入调用会报权限错误（`permission.md:18-49`）。`permissions` 支持动态申请（`app-json.mdx:113-115`）。
- 官方 caution：`The production version of the firmware does not include the dynamic privileges section that requires user authorization at this time.`（`permission.md:12-14`）——生产固件当时可能不包含动态权限部分；需按真机验证，状态 `PARTIAL`/文档备注。
- 动态权限 API：`queryPermission`、`requestPermission` 均为 `@zos/app`，API_LEVEL `3.0`（`reference/device-app-api/newAPI/app/`）。持续运行 App Service 需 `device:os.bg_service` 并在代码里查询/申请（`app-service.md:151-157`）。状态 `SUPPORTED`（Device App / App Service，API_LEVEL `3.0`，需 `app.json` 权限与用户授权）。
- 已在官方 Device API 文档中出现的权限码（供检索，完整列表以各页 `permission code:` 标注为准）：

| 权限码 | 关联 API/模块（示例） | API_LEVEL | 依据 |
| --- | --- | --- | --- |
| `data:os.device.info` | `getDeviceInfo`、`getDataDiskInfo` | 2.0 / 5.0（`getDataDiskInfo`） | `device/getDeviceInfo.mdx`、`getDataDiskInfo.mdx` |
| `device:os.local_storage` | `@zos/storage` localStorage / ShareLocalStorage | 2.0 / 3.0 | `storage/localStorage*.mdx`、`ShareLocalStorage.mdx` |
| `device:os.bg_service` | `@zos/app-service`、`AppService()`、动态权限示例 | 3.0 | `app-service/*.mdx`、`global/AppService.mdx`、`app/requestPermission.mdx` |
| `device:os.alarm` | `@zos/alarm` | 3.0 | `alarm/*.mdx` |
| `device:os.notification` | `@zos/notification` | 3.0 | `notification/*.mdx` |
| `device:os.accelerometer` / `device:os.barometer` / `device:os.compass` / `device:os.geolocation` / `device:os.gyroscope` | 对应传感器 | 3.0 / 2.1 / 3.0 / 2.1 / 3.0 | `sensor/Accelerometer.mdx`、`Barometer.mdx`、`Compass.mdx`、`Geolocation.mdx`、`Gyroscope.mdx` |
| `data:user.hd.spo2` / `data:user.hd.body_temp` / `data:user.hd.calorie` / `data:user.hd.distance` / `data:user.hd.fat_burning` / `data:user.hd.heart_rate` / `data:user.hd.pai` / `data:user.hd.sleep` / `data:user.hd.stand` / `data:user.hd.step` / `data:user.hd.stress` / `data:user.hd.workout` | 对应健康传感器 / Workout / `getSportData` | 按模块（2.0/3.0/3.6） | `sensor/*.mdx`、`app-access/getSportData.mdx` |
| `data:user.health` | `addHealthData` | 3.0 | `user/addHealthData.mdx` |
| `data:user.info` | `getProfile` | 2.0 | `user/getProfile.mdx` |
| `device:os.input.method` | 自定义键盘（官方示例 `4.2`） | 4.2 | `official-samples/application/4.2/{simple-keyboard,t9-keyboard}/app.json`；`guides/keyboard/*.mdx` 未标 `permission code:`，使用前按官方键盘文档核对 |
| `event:*`（如 `event:os.system.*`、`event:os.bp.*`、`event:os.health.*`、`event:os.weather.*`、`event:customize.test`） | System Event 监听 / `emitCustomSystemEvent` | 3.0 | `guides/framework/device/system-event.md`、`app/emitCustomSystemEvent.mdx` |
| `device:os.ble` | `@zos/ble` 示例项目 `app.json` 中声明 | 示例 `minVersion` 3.0 | `official-samples/application/3.0/3.0-feature/app.json`、`3.0/download/app.json`；`ble/*.mdx` 各页未标 `permission code:`，使用前需按官方 BLE 页面与示例再次核对 |
| `gps` | 仅见旧 1.0 表盘示例 `permissions` 数组 | 1.0 | `official-samples/watchface/1.0/*/app.json`；新 API 用 `device:os.geolocation` |

注意：权限码不是所有 API 都需要；没有在 API 页标 `permission code:` 的 API 不要臆造权限码。官方 Device API 的 248 个页面中仅 36 页带 `permission code:` 标注；`@zos/ble` 页面未标 `permission code:`，BLE 所需权限请以官方示例 `app.json` 与 BLE 文档正文交叉核对。自定义键盘的 `device:os.input.method` 只见于 4.2 官方示例 `app.json` 与键盘文档，使用前同样核对。

## 5. 文件系统（FS）

依据：`docs/guides/framework/device/fs.md`、`docs/reference/device-app-api/newAPI/fs/*.mdx`、`docs/guides/best-practice/persistence-storage.mdx`。

| 项目 | 官方规则 | 状态 |
| --- | --- | --- |
| `/assets` | 存放 Mini Program 资源，只读；`statAssetsSync`、`openAssetsSync` 以 `/assets` 为根 | `SUPPORTED`（Device App；两 API 均 API_LEVEL `2.0`） |
| `/data` | 每个 Mini Program 独立、可读写、互相隔离；除 `statAssetsSync`/`openAssetsSync` 外其余 FS API 以 `/data` 为根 | `SUPPORTED`（Device App；FS API 全部 `2.0`） |
| 开发目录 `/assets/raw` | 编译打包时复制到 Mini Program `/assets` 目录 | `SUPPORTED`（Device App，编译期约定） |
| 绝对路径前缀 | Zepp OS 3.0 起支持 `assets://`（只读）与 `data://`（可写）前缀 | `SUPPORTED`（Device App，3.0+） |
| `@zos/fs` API 清单 | `openSync`、`openAssetsSync`、`closeSync`、`readSync`、`writeSync`、`readFileSync`、`writeFileSync`、`renameSync`、`rmSync`、`mkdirSync`、`readdirSync`、`statSync`、`statAssetsSync`（全部 API_LEVEL `2.0`） | `SUPPORTED`（Device App，2.0） |
| App Service 中写文件 | 仅熄屏或 AOD 显示模式可用 | `PARTIAL`（App Service；`app-service.md:143`） |
| `hmFS` 旧式写法 | `fs.md:66-72` 仍展示 `hmFS.open_asset` 旧 API；2.0+ 官方 API 在 `@zos/fs`。旧示例不可直接当作 2.0 新 API 使用 | 旧 API `PARTIAL`（仅 1.0/兼容；新项目用 `@zos/fs`） |

官方导入与示例见 `docs/reference/device-app-api/newAPI/fs/*.mdx`；`@zos/fs` 的文件句柄/option 参数以各页为准，不要套用 Node.js `fs`。

## 6. 存储（Storage）

依据：`docs/reference/device-app-api/newAPI/storage/*.mdx`、`share-storage/*.mdx`、`docs/guides/best-practice/persistence-storage.mdx`。

| 能力 | 官方 API | API_LEVEL | 权限/环境 | 状态 |
| --- | --- | --- | --- | --- |
| 本地持久存储（单例） | `import { localStorage } from '@zos/storage'`：`setItem/getItem/removeItem/clear`，卸载小程序后清除 | `2.0` | Device App；`device:os.local_storage` | `SUPPORTED`（Device App，2.0） |
| 本地存储实例 | `import { LocalStorage } from '@zos/storage'`；`new LocalStorage(storagePath?)` | `3.0` | Device App；`device:os.local_storage` | `SUPPORTED`（Device App，3.0） |
| 会话存储（单例/实例） | `import { sessionStorage, SessionStorage } from '@zos/storage'`；退出 Mini Program 后清除；`SessionStorage` 每实例独立内存 | `2.0` | Device App；无权限标注 | `SUPPORTED`（Device App，2.0） |
| TypedStorage | `TypedStorage`：bool/int/string 等系统属性键值；`new TypedStorage(scope?)` | `3.0` | Device App | `SUPPORTED`（Device App，3.0） |
| 跨应用共享存储/文件系统 | `ShareLocalStorage`、`ShareTypedStorage`（`@zos/storage`）发布；`LocalStorage`、`TypedStorage`、`FileSystem`（`@zos/share-storage`）按 appId 读取 | `3.0` | Device App；`ShareLocalStorage` 需 `device:os.local_storage` | `SUPPORTED`（Device App，3.0） |
| Settings Storage | `settings.settingsStorage.setItem/getItem/removeItem/clear/toObject/length/addListener` | Side Service API（未标 API_LEVEL） | 仅手机端 Settings App 与 Side Service；**不是** Device App API | `SUPPORTED`（Settings App / Side Service）；Device App 中 `UNSUPPORTED`/不可用 |
| 浏览器 `window.localStorage` / `window.sessionStorage` | 官方无 `window` 对象文档 | — | 任意 Zepp OS 运行环境 | `UNSUPPORTED`（不存在浏览器全局；同名能力仅通过 `@zos/storage` 模块，整体能力标 `PARTIAL`） |

## 7. `app.json` 与项目结构

依据：`docs/reference/app-json.mdx`、`docs/guides/architecture/folder-structure.mdx`、`docs/guides/quick-start/create.mdx`、`environment.mdx`、`official-samples/zeppos-samples/`。

### 7.1 `app.json` 要点（当前 `configVersion: "v3"`）

| 字段 | 规则 | 依据 |
| --- | --- | --- |
| `configVersion` | 当前 `v3`；`v1` 已弃用；文中标 v3 的特性都要求 v3 配置 | `app-json.mdx:10-12,21-31` |
| `app` | 含 `appId`、`appName`、`appType`（`app` 或 `watchface`）、`version{code,name}`、`icon`、`vender`、`description` 等 | `app-json.mdx:33-75` |
| `runtime.apiVersion` | `minVersion`（最低 API_LEVEL，必填；低于它不可安装/升级）、`compatible`、`target` | `app-json.mdx:86-111`、`compatibility.md:40-44` |
| `runtime.type` | `0` QuickJS-js（默认，`.js`）、`1` C 解释器（`.c`）、`2` QuickJS-bytecode（`.bin`） | `app-json.mdx:84` |
| `permissions` | 权限码字符串数组；未列出的权限申请无效 | `app-json.mdx:113-121` |
| `targets` | 构建目标；**键名必须与 `/assets/<key>` 资源子目录一致** | `app-json.mdx:123-135`、`folder-structure.mdx:22-34` |
| `targets.*.platforms` | v3 用 `st`（`r`/`s`/`b`）、`sr`（`w+宽度`，如 `w320`）等；v2 的 `deviceSource` 见 `app-json.mdx:283-296` | `app-json.mdx:283-296`、`screen-adaption.md:33-71` |
| `targets.*.designWidth` | 设计稿基准宽度；用于 `px()` 缩放；未配置时默认圆屏 480、方屏 390、手环 194 | `app-json.mdx:135`、`screen-adaption.md:93-99` |
| `targets.*.module` | 可用模块：`shortcut`、`page`、`app-widget`、`secondary-widget`、`watch-widget`、`watchface`、`app-side`、`setting`、`app-service`（v3）、`app-event`（v3）；`app` 类型需 `page`，`watchface` 类型需 `watchface` | `app-json.mdx:161-175` |
| `module.page.pages` | 页面路径数组，至少一个；默认第一个为入口 | `app-json.mdx:231-237` |
| `module.app-side.path` / `module.setting.path` | Side Service / Settings App 入口路径 | `app-json.mdx:267-281` |
| `i18n` / `defaultLanguage` | 国际化配置与默认语言 | `app-json.mdx:17-18` |
| v2 旧配置 | 官方 1.0/2.0 示例使用 `configVersion: "v2"` 与 `deviceSource` 平台列表；新项目用 v3；v2 写法仅用于读旧示例 | `official-samples/application/1.0/*/app.json`、`2.0/*/app.json` |

### 7.2 目录结构（官方示例，`folder-structure.mdx:8-45`）

```text
app.js                      // App() 注册
app.json                    // 配置
app-side/index.js           // Side Service（可选）
setting/index.js            // Settings App（可选）
app-widget/index.js         // Shortcut Card（可选）
secondary-widget/index.js   // SecondaryWidget（可选）
assets/<target>/...         // 资源目录，<target> 与 app.json targets 键名一致
page/home/index.page.js     // 页面逻辑
page/home/index.layout.js   // 页面样式/布局（推荐与逻辑分离）
page/i18n/<lang>.po         // 设备端多语言（文件名必须 `${key}.po`）
utils/...                   // 工具函数
```

- 推荐把样式放 `layout.js`，便于做屏幕适配（`folder-structure.mdx:47-49`）。
- `.po` 文件命名必须是 `${key}.po`，语言代码映射见 `reference/related-resources/language-list.mdx`（`folder-structure.mdx:51-55`）。
- 示例项目 README 提醒：使用前替换 `app.json` 中的 `appId`（`official-samples/zeppos-samples/README.md` 的 NOTICE）。
- 工具链：官方 Quick Start 要求 Node.js（推荐 LTS）与 Zeus CLI；`zeus create hello-world` 创建项目，`zeus dev` 实时预览（`docs/guides/quick-start.mdx`、`environment.mdx`、`create.mdx`）。工具链是开发机环境，不属于手表运行环境，不能据此推断手表 JS 能力。

## 8. 快速核对清单（写代码前）

1. 目标是 Device App / Settings App / Side Service / App Service / Watchface / Workout Extension 中哪一个？API 与生命周期不可混用。
2. Device App 代码用到的每个 `@zos/*` API 是否在 `lookup-index.md` 中找到 API_LEVEL 与必要权限？
3. 是否误用了浏览器/Node.js 全局（`window`、`document`、`fetch`、`require`、Node `fs`、`process` 等）？是→删除并改用官方 API。
4. `app.json` 是否 v3、`minVersion` 是否正确、`permissions` 是否补齐、`targets.module` 是否配置？
5. 是否按 API_LEVEL 而非 Zepp OS 版本/设备发布时间判断兼容性？
6. App Service 代码是否只用了官方限用表中 YES 的 API？
