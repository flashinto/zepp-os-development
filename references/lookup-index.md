# 官方文档与 Samples 查找索引（lookup-index）

> 依据：本地官方仓库 `references/official-docs/zeppos-docs/`（HEAD `f0f336f`，2026-12-15）与 `references/official-samples/zeppos-samples/`（HEAD `7cee748`，2026-01-13）。链接均为本 Skill 内相对路径。
>
> 本索引由脚本解析仓库文件生成并人工核对：Device App API 参考 `docs/reference/device-app-api/newAPI/` 共 **248 个页面 / 25 个模块**（全部列出）；官方 Samples 共 **33 个项目**（全部列出）。若同步后数字变化，重新运行校验/更新。

**优先级**：本地官方 Docs > 本地官方 Samples > 官方线上文档（<https://docs.zepp.com>）> 其他可信辅助资料（只作辅助，不覆盖官方结论）。

**状态标记**：`SUPPORTED` / `UNSUPPORTED` / `PARTIAL` / `UNVERIFIED`（定义见 `README.md`）。

## 1. 任务路由（先用这里定位）

| 你在做什么 | 先读本地 Docs（相对 `docs/`） | 再读核心参考 / Samples |
| --- | --- | --- |
| 新建项目、工具链、模拟器、调试 | [quick-start/environment](official-docs/zeppos-docs/docs/guides/quick-start/environment.mdx)、[create](official-docs/zeppos-docs/docs/guides/quick-start/create.mdx)、[development](official-docs/zeppos-docs/docs/guides/quick-start/development.mdx)、[debug](official-docs/zeppos-docs/docs/guides/best-practice/debug.mdx)、[tools/cli/index](official-docs/zeppos-docs/docs/guides/tools/cli/index.md)、[tools/zepp-app](official-docs/zeppos-docs/docs/guides/tools/zepp-app.mdx) | `core/runtime.md` §7；Samples `application/{1.0,2.0,3.0,4.0}/hello-world` |
| 整体架构、四类运行环境、通信关系 | [architecture/arc](official-docs/zeppos-docs/docs/guides/architecture/arc.mdx)、[folder-structure](official-docs/zeppos-docs/docs/guides/architecture/folder-structure.mdx)、[framework/device/intro](official-docs/zeppos-docs/docs/guides/framework/device/intro.md) | `core/runtime.md` §1–3；Samples `fetch-api`、`todo-list`、`download`、`post-health-data` |
| 生命周期、页面注册、路由、跨页传参 | [life-cycle](official-docs/zeppos-docs/docs/guides/framework/device/life-cycle.md)、[app](official-docs/zeppos-docs/docs/guides/framework/device/app.md)、[page](official-docs/zeppos-docs/docs/guides/framework/device/page.mdx)、[router](official-docs/zeppos-docs/docs/guides/framework/device/router.md)、[cross-page-communications](official-docs/zeppos-docs/docs/guides/best-practice/cross-page-communications.mdx) | `core/runtime.md` §3；[global/App](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/App.mdx)、[global/Page](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/Page.mdx)、`router/*` |
| Device App UI / Widget / 动画 / 事件 | [newAPI/ui/](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/)（widget 目录）、[best-practice/widget-group](official-docs/zeppos-docs/docs/guides/best-practice/widget-group.mdx) | §4 的 `ui` 模块；`core/canvas.md`；Samples `application/2.0/showcase`、`application/4.0/4.0-feature` |
| Canvas 绘图 | [ui/widget/CANVAS](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CANVAS.mdx)、[ui/addEventListener](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/addEventListener.mdx) | `core/canvas.md`；Samples `application/3.0/3.0-feature/pages/canvas.js`（旧写法，注意差异） |
| Flex 布局 / Widget getter-setter / Inspector（4.0） | [framework/device/layout](official-docs/zeppos-docs/docs/guides/framework/device/layout.md)、[ui/updateLayout](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/updateLayout.mdx)、[ui/gettersetter](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/gettersetter.mdx)、[new-features-40](official-docs/zeppos-docs/docs/guides/version-info/new-features-40.md) | §4 的 `ui` 模块；Samples `application/4.0/4.0-feature`（TC_01/02/03） |
| 屏幕适配、多屏、设备列表、兼容性 | [screen-adaption](official-docs/zeppos-docs/docs/guides/framework/device/screen-adaption.md)、[multi-screen-adaption](official-docs/zeppos-docs/docs/guides/best-practice/multi-screen-adaption.mdx)、[code-adaptations-for-new-devices](official-docs/zeppos-docs/docs/guides/best-practice/code-adaptations-for-new-devices.mdx)、[device-list](official-docs/zeppos-docs/docs/reference/related-resources/device-list.mdx) | `core/device-compatibility.md`、`core/device-list.md`、`core/device-list.json`；Samples `application/3.0/hello-world`、`4.0/calories`、`workout-extensions` |
| API_LEVEL、版本兼容、各版本新特性 | [compatibility](official-docs/zeppos-docs/docs/guides/framework/device/compatibility.md)、[version-choose](official-docs/zeppos-docs/docs/guides/version-info/version-choose.md)、[new-features-21](official-docs/zeppos-docs/docs/guides/version-info/new-features-21.md)、…、[new-features-50](official-docs/zeppos-docs/docs/guides/version-info/new-features-50.md)、[app-json](official-docs/zeppos-docs/docs/reference/app-json.mdx) | `core/api-level.md`；§4 逐 API API_LEVEL；`core/device-compatibility.md` §2.1 |
| JavaScript 支持、禁用 API、Promise/Timers 冲突 | [device/js-support](official-docs/zeppos-docs/docs/guides/framework/device/js-support.md)、[app-settings/js-support](official-docs/zeppos-docs/docs/guides/framework/app-settings/js-support.md)、[global/](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/) | `core/javascript-support.md`；Samples `2.0/todo-list/shared/device-polyfill.js`、`4.2/t9-keyboard` |
| 权限声明与动态权限 | [permission](official-docs/zeppos-docs/docs/guides/framework/device/permission.md)、[app-json](official-docs/zeppos-docs/docs/reference/app-json.mdx)（`permissions`）、[app/queryPermission](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/queryPermission.mdx)、[app/requestPermission](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/requestPermission.mdx) | `core/runtime.md` §4；§5 权限码速查；各 API 页 `permission code:` |
| 文件系统 FS 与存储 localStorage/sessionStorage | [fs](official-docs/zeppos-docs/docs/guides/framework/device/fs.md)、[fs/*](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/)、[storage/*](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/)、[share-storage/*](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/share-storage/)、[persistence-storage](official-docs/zeppos-docs/docs/guides/best-practice/persistence-storage.mdx) | `core/runtime.md` §5–6、`core/javascript-support.md` §1；§4 的 `fs`/`storage`/`share-storage` |
| App Service、后台服务、定时唤醒 | [app-service](official-docs/zeppos-docs/docs/guides/framework/device/app-service.md)、[app-service/*](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/)、[global/AppService](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/AppService.mdx)、[timer/*](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/timer/) | `core/runtime.md` §3.2；Samples `application/3.0/notification`、`application/3.0/3.0-feature`（`bgService`/`time_service`/`system_event_service`） |
| 系统事件 System Event、系统通知 Notification、闹钟 Alarm | [system-event](official-docs/zeppos-docs/docs/guides/framework/device/system-event.md)、[system-notification](official-docs/zeppos-docs/docs/guides/framework/device/system-notification.md)、[newAPI/alarm/](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/alarm/)、[newAPI/notification/](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/notification/)、[app/emitCustomSystemEvent](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/emitCustomSystemEvent.mdx) | Samples `application/3.0/notification`、`application/3.0/3.0-feature/pages/{alarm,newAlarm,notification,systemEvent,bgService}.js` |
| 网络请求、BLE 通信、Side Service、ZML | [bluetooth-communication](official-docs/zeppos-docs/docs/guides/best-practice/bluetooth-communication.mdx)、[side-service/intro](official-docs/zeppos-docs/docs/guides/framework/side-service/intro.md)、[side-service/register](official-docs/zeppos-docs/docs/guides/framework/side-service/register.md)、[side-service-api/fetch](official-docs/zeppos-docs/docs/reference/side-service-api/fetch.mdx)、[side-service-api/messaging](official-docs/zeppos-docs/docs/reference/side-service-api/messaging.mdx)、[device/ble-central](official-docs/zeppos-docs/docs/guides/framework/device/ble-central.md) | `core/runtime.md` §2；§4 的 `ble` 模块；Samples `application/3.0/fetch-api`、`application/3.0/download`、`application/2.0/todo-list`、`application/3.0/todo-list` |
| Side Service 下载文件 / 文件传输 / 图片转换 | [side-service-api/download-file](official-docs/zeppos-docs/docs/reference/side-service-api/download-file.mdx)、[transfer-file](official-docs/zeppos-docs/docs/reference/side-service-api/transfer-file.mdx)、[image-convert](official-docs/zeppos-docs/docs/reference/side-service-api/image-convert.mdx)、[device newAPI/transfer-file](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/transfer-file/TransferFile.mdx) | Samples `application/3.0/download`（`app-side/*-module.js`） |
| Settings App（手机端设置页） | [app-settings/intro](official-docs/zeppos-docs/docs/guides/framework/app-settings/intro.md)、[register](official-docs/zeppos-docs/docs/guides/framework/app-settings/register.md)、[ui-intro](official-docs/zeppos-docs/docs/guides/framework/app-settings/ui-intro.md)、[app-settings-api/](official-docs/zeppos-docs/docs/reference/app-settings-api/)（ui 组件） | `core/runtime.md` §3.3；Samples `application/*/todo-list/setting`、`post-health-data/MiniProgram/setting` |
| 传感器、健康数据、用户资料 | [device newAPI/sensor/](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/)、[user/getProfile](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/user/getProfile.mdx)、[user/addHealthData](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/user/addHealthData.mdx)、[sensor/Workout](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Workout.mdx)、[app-access/getSportData](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-access/getSportData.mdx) | §4 的 `sensor`/`user`/`app-access`；Samples `application/2.0/showcase/page/sensor`、`application/3.0/3.0-feature/pages/{acc,gps,gyro,heart,sleep,spo2,stress,workout}.js`、`post-health-data` |
| 表盘 Watchface | [watchface/watchface-quick-start](official-docs/zeppos-docs/docs/watchface/watchface-quick-start.mdx)、[watchface/app-json](official-docs/zeppos-docs/docs/watchface/app-json.md)、[watchface/api/](official-docs/zeppos-docs/docs/watchface/api/)（旧 `hm*` API）、[watchface/specification](official-docs/zeppos-docs/docs/watchface/specification.md)、[tools/watchface](official-docs/zeppos-docs/docs/guides/tools/watchface/index.md) | Samples `watchface/1.0/{basketball,color-world,simple,timer}`（旧 API）、`watchface/3.0/timer`（新 API） |
| 运动扩展 Workout Extension（`data-widget`） | [workout-extension/intro](official-docs/zeppos-docs/docs/guides/workout-extension/intro.mdx)、[quick-start](official-docs/zeppos-docs/docs/guides/workout-extension/quick-start.mdx)、[distribute](official-docs/zeppos-docs/docs/guides/workout-extension/distribute.mdx)、[global/DataWidget](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/DataWidget.mdx) | `core/javascript-support.md` §1.4、`core/device-compatibility.md` §3；Samples `workout-extensions/3.5/*`（`app.json` 均 `minVersion 3.6`） |
| 自定义键盘 / 输入法（4.2） | [keyboard/intro](official-docs/zeppos-docs/docs/guides/keyboard/intro.mdx)、[keyboard/quick-start](official-docs/zeppos-docs/docs/guides/keyboard/quick-start.mdx)、[ui/keyboard](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/keyboard.mdx)、[new-features-42](official-docs/zeppos-docs/docs/guides/version-info/new-features-42.md) | Samples `application/4.2/simple-keyboard`、`application/4.2/t9-keyboard`（注意 Promise/setTimeout 冲突） |
| 国际化 i18n / 语言列表 | [i18n/getText](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/i18n/getText.mdx)、[language-list](official-docs/zeppos-docs/docs/reference/related-resources/language-list.mdx)、[best-practice/i18n](official-docs/zeppos-docs/docs/guides/best-practice/i18n.mdx) | `core/runtime.md` §7.2；Samples `hello-world`、`calories` 的 `page/i18n/*.po` |
| 错误处理、日志、发布/CLI | [error-catch](official-docs/zeppos-docs/docs/guides/best-practice/error-catch.mdx)、[debug](official-docs/zeppos-docs/docs/guides/best-practice/debug.mdx)、[tools/cli/index](official-docs/zeppos-docs/docs/guides/tools/cli/index.md)、[tools/npm/index](official-docs/zeppos-docs/docs/guides/tools/npm/index.mdx) | `core/runtime.md` §3.3 日志说明；官方 FAQ `docs/guides/faq/` |

## 2. 核心参考导航（`references/core/`）

| 文件 | 内容 |
| --- | --- |
| [`core/runtime.md`](core/runtime.md) | 四类运行环境与通信、生命周期/路由、App Service、权限、FS、Storage、`app.json` 与目录结构 |
| [`core/javascript-support.md`](core/javascript-support.md) | Device/Settings/Side Service/App Service/Watchface/Workout Extension 的 JS 能力矩阵、禁用 API、Promise/Timers 官方冲突 |
| [`core/api-level.md`](core/api-level.md) | API_LEVEL 定义/比较规则、`minVersion`、运行时查询、1.0–5.0 引入能力、官方冲突与兼容性决策流程 |
| [`core/device-compatibility.md`](core/device-compatibility.md) | 按 API_LEVEL 判断兼容性、34 款 Zepp OS 设备统计与阈值对照、屏幕形状/分辨率/适配、Bip Max 特例 |
| [`core/device-list.md`](core/device-list.md) / [`core/device-list.json`](core/device-list.json) | 官方设备表的完整数据（34 款 Zepp OS + 7 款 Non-Zepp OS，字段与来源说明见 JSON） |
| [`core/canvas.md`](core/canvas.md) | Canvas Widget（API_LEVEL 3.0）完整方法/参数/事件、示例、与旧 `3.0-feature/pages/canvas.js` 的差异 |

## 3. 官方指南与参考目录速查（均在 `references/official-docs/zeppos-docs/docs/`）

| 目录/入口 | 内容 |
| --- | --- |
| [guides/architecture/arc.mdx、folder-structure.mdx](official-docs/zeppos-docs/docs/guides/architecture/arc.mdx) | 整体架构/通信、项目目录（[folder-structure](official-docs/zeppos-docs/docs/guides/architecture/folder-structure.mdx)） |
| [guides/quick-start/](official-docs/zeppos-docs/docs/guides/quick-start/) | environment、create、development、preview、simulator-dev |
| [guides/framework/device/](official-docs/zeppos-docs/docs/guides/framework/device/) | intro、compatibility、js-support、permission、app、page、life-cycle、router、fs、app-service、screen-adaption、layout、secondary-widget、system-event、system-notification、ble-central |
| [guides/framework/app-settings/](official-docs/zeppos-docs/docs/guides/framework/app-settings/) | intro、js-support、register、ui-intro |
| [guides/framework/side-service/](official-docs/zeppos-docs/docs/guides/framework/side-service/) | intro、register |
| [guides/best-practice/](official-docs/zeppos-docs/docs/guides/best-practice/) | bluetooth-communication、cross-page-communications、debug、error-catch、i18n、multi-screen-adaption、persistence-storage、widget-group、code-adaptations-for-new-devices 等 |
| [guides/workout-extension/](official-docs/zeppos-docs/docs/guides/workout-extension/) | intro、quick-start、distribute |
| [guides/keyboard/](official-docs/zeppos-docs/docs/guides/keyboard/) | intro、quick-start（自定义键盘） |
| [guides/version-info/](official-docs/zeppos-docs/docs/guides/version-info/) | new-features（2.0）、new-features-21/30/35/40/42/50、new-api、migration-guide、version-choose |
| [guides/tools/](official-docs/zeppos-docs/docs/guides/tools/) | cli、npm、simulator、vscode-extension、watchface、zepp-app（真机日志/查询 API_LEVEL） |
| [guides/faq/](official-docs/zeppos-docs/docs/guides/faq/) | 环境、模拟器、图标、发布等 FAQ |
| [reference/app-json.mdx](official-docs/zeppos-docs/docs/reference/app-json.mdx) | `app.json` v3 字段（app、runtime.apiVersion、permissions、targets、module、platforms 等） |
| [reference/device-app-api/newAPI/](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/) | Device App 新 API（248 页 / 25 模块，见 §4） |
| [reference/app-settings-api/](official-docs/zeppos-docs/docs/reference/app-settings-api/) | Settings App API：`global`、`settings-storage` 与 13 个 UI 组件（auth/button/image/link/section/select/slider/text/textimagerow/textinput/toast/toggle/view） |
| [reference/side-service-api/](official-docs/zeppos-docs/docs/reference/side-service-api/) | `fetch`、`messaging`、`settings-storage`、`download-file`、`transfer-file`、`image-convert`、`global` |
| [reference/related-resources/](official-docs/zeppos-docs/docs/reference/related-resources/) | `device-list.mdx`、`language-list.mdx`、`physical-keys.mdx`、`design-resources.mdx` |
| [watchface/](official-docs/zeppos-docs/docs/watchface/) | `watchface-quick-start.mdx`、`app-json.md`、`specification.md`、`design-resources.md`、`api/`（旧 `hmUI`/`hmSensor`/`hmSetting`/`hmFS`/`timer`/`hmBle`） |
| [samples/](official-docs/zeppos-docs/docs/samples/) | Calories、ToDoList、FetchAPI、Showcase、colorWorld、basketball、timer 的文字说明 |

## 4. Device App API 全量索引（25 模块 / 248 页面）

> 说明：下列 `API_LEVEL` 取自各页面正文的 `Start(s/ed) from API_LEVEL` / `Supported (since/from) API_LEVEL` 标注；`crypto` 前 4 页从页内算法表的 API_LEVEL 列提取（`3.0`）。`权限` 列为页面 `permission code:` 原文；`—` 表示该页未标权限码（不等于绝不需要权限，需交叉核对正文/示例）。参数与返回值的字段级 API_LEVEL 以页面参数表为准。

### `@zos/alarm` — 3 个页面（`3.0` × 3）

闹钟/定时唤醒能力；App Service 单次执行的唤起源之一。全部页面 API_LEVEL `3.0`，均标 `device:os.alarm`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [cancel.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/alarm/cancel.mdx) | cancel | `3.0` | device:os.alarm |
| [getAllAlarms.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/alarm/getAllAlarms.mdx) | getAllAlarms | `3.0` | device:os.alarm |
| [set.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/alarm/set.mdx) | set | `3.0` | device:os.alarm |

### `@zos/app` — 7 个页面（`2.0` × 2 / `3.0` × 3 / `4.0` × 2）

读取小程序包信息/场景、动态权限查询与申请、发出自定义 System Event、性能信息。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [emitCustomSystemEvent.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/emitCustomSystemEvent.mdx) | emitCustomSystemEvent | `3.0` | — |
| [getPackageInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/getPackageInfo.mdx) | getPackageInfo | `2.0` | — |
| [getPackageInfoById.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/getPackageInfoById.mdx) | getPackageInfoById | `4.0` | — |
| [getPerformance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/getPerformance.mdx) | getPerformance | `4.0` | — |
| [getScene.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/getScene.mdx) | getScene | `2.0` | — |
| [queryPermission.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/queryPermission.mdx) | queryPermission | `3.0` | — |
| [requestPermission.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app/requestPermission.mdx) | requestPermission | `3.0` | — |

### `@zos/app-access` — 1 个页面（`3.6` × 1）

运动扩展访问运动数据（`getSportData`，API_LEVEL `3.6`，需 `data:user.hd.workout`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [getSportData.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-access/getSportData.mdx) | getSportData | `3.6` | data:user.hd.workout |

### `@zos/app-service` — 4 个页面（`3.0` × 4）

App Service 启停/退出/枚举；API_LEVEL `3.0`，需 `device:os.bg_service`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [exit.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/exit.mdx) | exit | `3.0` | device:os.bg_service |
| [getAllAppServices.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/getAllAppServices.mdx) | getAllAppServices | `3.0` | device:os.bg_service |
| [start.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/start.mdx) | start | `3.0` | device:os.bg_service |
| [stop.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/stop.mdx) | stop | `3.0` | device:os.bg_service |

### `@zos/ble` — 30 个页面（`2.0` × 6 / `3.0` × 24）

BLE 连接/收发/监听（`2.0`）与 BLE Master 主模式 `mst*`（`3.0`）。页面未标 `permission code:`，示例 `app.json` 使用 `device:os.ble`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [addListener.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/addListener.mdx) | addListener | `2.0` | — |
| [connectStatus.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/connectStatus.mdx) | connectStatus | `2.0` | — |
| [createConnect.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/createConnect.mdx) | createConnect | `2.0` | — |
| [disConnect.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/disConnect.mdx) | disConnect | `2.0` | — |
| [mstBuildProfile.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstBuildProfile.mdx) | mstBuildProfile | `3.0` | — |
| [mstConnect.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstConnect.mdx) | mstConnect | `3.0` | — |
| [mstDestroyProfileInstance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstDestroyProfileInstance.mdx) | mstDestroyProfileInstance | `3.0` | — |
| [mstDisconnect.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstDisconnect.mdx) | mstDisconnect | `3.0` | — |
| [mstGetConnIdByRemoteAddr.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstGetConnIdByRemoteAddr.mdx) | mstGetConnIdByRemoteAddr | `3.0` | — |
| [mstGetProfileInstance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstGetProfileInstance.mdx) | mstGetProfileInstance | `3.0` | — |
| [mstOffAllCb.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOffAllCb.mdx) | mstOffAllCb | `3.0` | — |
| [mstOnCharaNotification.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnCharaNotification.mdx) | mstOnCharaNotification | `3.0` | — |
| [mstOnCharaReadComplete.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnCharaReadComplete.mdx) | mstOnCharaReadComplete | `3.0` | — |
| [mstOnCharaValueArrived.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnCharaValueArrived.mdx) | mstOnCharaValueArrived | `3.0` | — |
| [mstOnCharaWriteComplete.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnCharaWriteComplete.mdx) | mstOnCharaWriteComplete | `3.0` | — |
| [mstOnDescValueArrived.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnDescValueArrived.mdx) | mstOnDescValueArrived | `3.0` | — |
| [mstOnDescWriteComplete.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnDescWriteComplete.mdx) | mstOnDescWriteComplete | `3.0` | — |
| [mstOnPrepare.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnPrepare.mdx) | mstOnPrepare | `3.0` | — |
| [mstOnServiceChangeBegin.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnServiceChangeBegin.mdx) | mstOnServiceChangeBegin | `3.0` | — |
| [mstOnServiceChangeEnd.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstOnServiceChangeEnd.mdx) | mstOnServiceChangeEnd | `3.0` | — |
| [mstPair.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstPair.mdx) | mstPair | `3.0` | — |
| [mstPrepare.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstPrepare.mdx) | mstPrepare | `3.0` | — |
| [mstReadCharacteristic.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstReadCharacteristic.mdx) | mstReadCharacteristic | `3.0` | — |
| [mstReadDescriptor.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstReadDescriptor.mdx) | mstReadDescriptor | `3.0` | — |
| [mstStartScan.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstStartScan.mdx) | mstStartScan | `3.0` | — |
| [mstStopScan.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstStopScan.mdx) | mstStopScan | `3.0` | — |
| [mstWriteCharacteristic.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstWriteCharacteristic.mdx) | mstWriteCharacteristic | `3.0` | — |
| [mstWriteDescriptor.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/mstWriteDescriptor.mdx) | mstWriteDescriptor | `3.0` | — |
| [removeListener.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/removeListener.mdx) | removeListener | `2.0` | — |
| [send.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ble/send.mdx) | send | `2.0` | — |

### `@zos/crypto` — 6 个页面（`3.0` × 5 / `5.0` × 1）

AES-CBC、CRC、MD5/SHA/HMAC、ECDSA 签名（`createCrypto`/`encryptKey`，`3.0`）与随机数 `getRandomValues`（`5.0`）。前 4 个算法页无统一 API_LEVEL 行，但页内算法表逐行标 `3.0`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [AESCrypto.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/crypto/AESCrypto.mdx) | AESCrypto | `3.0` | — |
| [CRCCrypto.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/crypto/CRCCrypto.mdx) | CRCCrypto | `3.0` | — |
| [DigestCrypto.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/crypto/DigestCrypto.mdx) | DigestCrypto | `3.0` | — |
| [ECDSACrypto.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/crypto/ECDSACrypto.mdx) | ECDSACrypto | `3.0` | — |
| [encryptKey.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/crypto/encryptKey.mdx) | encryptKey | `3.0` | — |
| [getRandomValues.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/crypto/getRandomValues.mdx) | getRandomValues | `5.0` | — |

### `@zos/device` — 3 个页面（`2.0` × 2 / `5.0` × 1）

设备信息与磁盘信息；`getDataDiskInfo` 为 API_LEVEL `5.0`，先检查 `isSuccess`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [getDataDiskInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/device/getDataDiskInfo.mdx) | getDataDiskInfo | `5.0` | data:os.device.info |
| [getDeviceInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/device/getDeviceInfo.mdx) | getDeviceInfo | `2.0` | data:os.device.info |
| [getDiskInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/device/getDiskInfo.mdx) | getDiskInfo | `2.0` | — |

### `@zos/display` — 13 个页面（`2.0` × 8 / `2.1` × 4 / `3.0` × 1）

屏幕亮度、亮屏时长、熄屏/唤醒、抬腕/掌压熄屏控制（`2.1`）及显示设置（`3.0`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [getAutoBrightness.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/getAutoBrightness.mdx) | getAutoBrightness | `2.0` | — |
| [getBrightness.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/getBrightness.mdx) | getBrightness | `2.0` | — |
| [getSettings.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/getSettings.mdx) | getSettings | `3.0` | — |
| [pauseDropWristScreenOff.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/pauseDropWristScreenOff.mdx) | pauseDropWristScreenOff | `2.1` | — |
| [pausePalmScreenOff.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/pausePalmScreenOff.mdx) | pausePalmScreenOff | `2.1` | — |
| [resetDropWristScreenOff.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/resetDropWristScreenOff.mdx) | resetDropWristScreenOff | `2.1` | — |
| [resetPageBrightTime.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/resetPageBrightTime.mdx) | resetPageBrightTime | `2.0` | — |
| [resetPalmScreenOff.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/resetPalmScreenOff.mdx) | resetPalmScreenOff | `2.1` | — |
| [setAutoBrightness.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/setAutoBrightness.mdx) | setAutoBrightness | `2.0` | — |
| [setBrightness.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/setBrightness.mdx) | setBrightness | `2.0` | — |
| [setPageBrightTime.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/setPageBrightTime.mdx) | setPageBrightTime | `2.0` | — |
| [setScreenOff.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/setScreenOff.mdx) | setScreenOff | `2.0` | — |
| [setWakeUpRelaunch.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/display/setWakeUpRelaunch.mdx) | setWakeUpRelaunch | `2.0` | — |

### `@zos/fs` — 13 个页面（`2.0` × 13）

Device App 文件系统（`/assets` 只读、`/data` 可写）；全部页面 API_LEVEL `2.0`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [closeSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/closeSync.mdx) | closeSync | `2.0` | — |
| [mkdirSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/mkdirSync.mdx) | mkdirSync | `2.0` | — |
| [openAssetsSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/openAssetsSync.mdx) | openAssetsSync | `2.0` | — |
| [openSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/openSync.mdx) | openSync | `2.0` | — |
| [readdirSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/readdirSync.mdx) | readdirSync | `2.0` | — |
| [readFileSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/readFileSync.mdx) | readFileSync | `2.0` | — |
| [readSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/readSync.mdx) | readSync | `2.0` | — |
| [renameSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/renameSync.mdx) | renameSync | `2.0` | — |
| [rmSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/rmSync.mdx) | rmSync | `2.0` | — |
| [statAssetsSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/statAssetsSync.mdx) | statAssetsSync | `2.0` | — |
| [statSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/statSync.mdx) | statSync | `2.0` | — |
| [writeFileSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/writeFileSync.mdx) | writeFileSync | `2.0` | — |
| [writeSync.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/fs/writeSync.mdx) | writeSync | `2.0` | — |

### `@zos/global` — 14 个页面（`2.0` × 12 / `3.0` × 1 / `3.6` × 1）

全局构造器/注册函数（`App`/`Page`/`AppService`/Widget）、`getApp`/`getCurrentPage`、`Buffer`/`console` 与全局定时器。全局定时器与 `device/js-support.md` 的 Timers 描述有冲突，见 `core/javascript-support.md` §2。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [App.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/App.mdx) | App | `2.0` | — |
| [AppService.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/AppService.mdx) | AppService | `3.0` | device:os.bg_service |
| [AppWidget.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/AppWidget.mdx) | AppWidget | `2.0` | — |
| [Buffer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/Buffer.mdx) | Buffer | `2.0` | — |
| [clearInterval.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/clearInterval.mdx) | clearInterval | `2.0` | — |
| [clearTimeout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/clearTimeout.mdx) | clearTimeout | `2.0` | — |
| [console.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/console.mdx) | console | `2.0` | — |
| [DataWidget.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/DataWidget.mdx) | DataWidget | `3.6` | — |
| [getApp.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/getApp.mdx) | getApp | `2.0` | — |
| [getCurrentPage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/getCurrentPage.mdx) | getCurrentPage | `2.0` | — |
| [Page.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/Page.mdx) | Page | `2.0` | — |
| [SecondaryWidget.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/SecondaryWidget.mdx) | SecondaryWidget | `2.0` | — |
| [setInterval.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/setInterval.mdx) | setInterval | `2.0` | — |
| [setTimeout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/setTimeout.mdx) | setTimeout | `2.0` | — |

### `@zos/i18n` — 1 个页面（`2.0` × 1）

Device App 国际化取词 `getText`（`2.0`）；`.po` 文件命名规则见 `core/runtime.md` §7.2。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [getText.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/i18n/getText.mdx) | getText | `2.0` | — |

### `@zos/interaction` — 9 个页面（`2.0` × 8 / `3.0` × 1）

按键、手势、旋转表冠、弹窗/Toast（`2.0`）与手腕动作 `onWristMotion`（`3.0`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [createModal.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/createModal.mdx) | createModal | `2.0` | — |
| [offDigitalCrown.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/offDigitalCrown.mdx) | offDigitalCrown | `2.0` | — |
| [offGesture.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/offGesture.mdx) | offGesture | `2.0` | — |
| [offKey.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/offKey.mdx) | offKey | `2.0` | — |
| [onDigitalCrown.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/onDigitalCrown.mdx) | onDigitalCrown | `2.0` | — |
| [onGesture.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/onGesture.mdx) | onGesture | `2.0` | — |
| [onKey.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/onKey.mdx) | onKey | `2.0` | — |
| [onWristMotion.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/onWristMotion.mdx) | onWristMotion | `3.0` | — |
| [showToast.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/interaction/showToast.mdx) | showToast | `2.0` | — |

### `@zos/media` — 3 个页面（`3.0` × 3）

音频播放与录音（`create`/`Player`/`Recorder`，API_LEVEL `3.0`）；App Service 仅官方限用表列 YES 的音频播放可用。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [create.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/media/create.mdx) | create | `3.0` | — |
| [Player.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/media/Player.mdx) | Player | `3.0` | — |
| [Recorder.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/media/Recorder.mdx) | Recorder | `3.0` | — |

### `@zos/notification` — 3 个页面（`3.0` × 3）

系统通知 `notify`/`cancel`/`getAllNotifications`（`3.0`，`device:os.notification`）；App Service 与用户交互的唯一官方方式。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [cancel.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/notification/cancel.mdx) | cancel | `3.0` | device:os.notification |
| [getAllNotifications.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/notification/getAllNotifications.mdx) | getAllNotifications | `3.0` | device:os.notification |
| [notify.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/notification/notify.mdx) | notify | `3.0` | device:os.notification |

### `@zos/page` — 6 个页面（`2.0` × 6）

页面滚动、Swiper 索引、滚动模式/锁与回到顶部（全部 `2.0`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [getScrollTop.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/page/getScrollTop.mdx) | getScrollTop | `2.0` | — |
| [getSwiperIndex.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/page/getSwiperIndex.mdx) | getSwiperIndex | `2.0` | — |
| [scrollTo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/page/scrollTo.mdx) | scrollTo | `2.0` | — |
| [setScrollLock.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/page/setScrollLock.mdx) | setScrollLock | `2.0` | — |
| [setScrollMode.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/page/setScrollMode.mdx) | setScrollMode | `2.0` | — |
| [swipeToIndex.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/page/swipeToIndex.mdx) | swipeToIndex | `2.0` | — |

### `@zos/router` — 10 个页面（`2.0` × 8 / `3.0` × 1 / `3.6` × 1）

页面跳转/返回/退出/回桌面/拉起应用（多数 `2.0`）、`checkSystemApp`（`3.0`）、`getAppIdByName`（`3.6`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [back.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/back.mdx) | back | `2.0` | — |
| [checkSystemApp.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/checkSystemApp.mdx) | checkSystemApp | `3.0` | — |
| [clearLaunchAppTimeout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/clearLaunchAppTimeout.mdx) | clearLaunchAppTimeout | `2.0` | — |
| [exit.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/exit.mdx) | exit | `2.0` | — |
| [getAppIdByName.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/getAppIdByName.mdx) | getAppIdByName | `3.6` | — |
| [home.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/home.mdx) | home | `2.0` | — |
| [launchApp.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/launchApp.mdx) | launchApp | `2.0` | — |
| [push.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/push.mdx) | push | `2.0` | — |
| [replace.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/replace.mdx) | replace | `2.0` | — |
| [setLaunchAppTimeout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/router/setLaunchAppTimeout.mdx) | setLaunchAppTimeout | `2.0` | — |

### `@zos/sensor` — 27 个页面（`2.0` × 15 / `2.1` × 2 / `3.0` × 8 / `3.6` × 2）

传感器与系统状态；按页面分属 `2.0`/`2.1`/`3.0`/`3.6`。App Service 中高功耗 Accelerometer/Geolocation/Gyroscope 不可用（见 `core/runtime.md` §3.2）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [Accelerometer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Accelerometer.mdx) | Accelerometer | `3.0` | device:os.accelerometer |
| [Barometer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Barometer.mdx) | Barometer | `2.1` | device:os.barometer |
| [Battery.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Battery.mdx) | Battery | `2.0` | — |
| [BloodOxygen.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/BloodOxygen.mdx) | BloodOxygen | `2.0` | data:user.hd.spo2 |
| [BodyTemperature.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/BodyTemperature.mdx) | BodyTemperature | `3.0` | data:user.hd.body_temp |
| [Buzzer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Buzzer.mdx) | Buzzer | `3.6` | — |
| [Calorie.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Calorie.mdx) | Calorie | `2.0` | data:user.hd.calorie |
| [checkSensor.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/checkSensor.mdx) | checkSensor | `3.0` | — |
| [Compass.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Compass.mdx) | Compass | `3.0` | device:os.compass |
| [Distance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Distance.mdx) | Distance | `2.0` | data:user.hd.distance |
| [FatBurning.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/FatBurning.mdx) | FatBurning | `2.0` | data:user.hd.fat_burning |
| [Geolocation.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Geolocation.mdx) | Geolocation | `2.1` | device:os.geolocation |
| [Gyroscope.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Gyroscope.mdx) | Gyroscope | `3.0` | device:os.gyroscope |
| [HeartRate.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/HeartRate.mdx) | HeartRate | `2.0` | data:user.hd.heart_rate |
| [Pai.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Pai.mdx) | Pai | `2.0` | data:user.hd.pai |
| [Screen.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Screen.mdx) | Screen | `3.0` | — |
| [Sleep.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Sleep.mdx) | Sleep | `2.0` | data:user.hd.sleep |
| [Stand.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Stand.mdx) | Stand | `2.0` | data:user.hd.stand |
| [Step.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Step.mdx) | Step | `2.0` | data:user.hd.step |
| [Stress.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Stress.mdx) | Stress | `2.0` | data:user.hd.stress |
| [SystemSounds.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/SystemSounds.mdx) | SystemSounds | `3.6` | — |
| [Time.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Time.mdx) | Time | `2.0` | — |
| [Vibrator.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Vibrator.mdx) | Vibrator | `2.0` | — |
| [Wear.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Wear.mdx) | Wear | `2.0` | — |
| [Weather.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Weather.mdx) | Weather | `2.0` | — |
| [Workout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Workout.mdx) | Workout | `3.0` | data:user.hd.workout |
| [WorldClock.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/WorldClock.mdx) | WorldClock | `3.0` | — |

### `@zos/settings` — 10 个页面（`2.0` × 6 / `2.1` × 3 / `3.0` × 1）

系统格式/单位/语言/目标/系统信息；`getSystemInfo`、`getTemperatureUnit`、`getTimeFormat` 为 `2.1`；`getSystemMode` 为 `3.0`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [getDateFormat.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getDateFormat.mdx) | getDateFormat | `2.0` | — |
| [getDistanceUnit.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getDistanceUnit.mdx) | getDistanceUnit | `2.0` | — |
| [getLanguage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getLanguage.mdx) | getLanguage | `2.0` | — |
| [getSleepTarget.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getSleepTarget.mdx) | getSleepTarget | `2.0` | — |
| [getSystemInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getSystemInfo.mdx) | getSystemInfo | `2.1` | — |
| [getSystemMode.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getSystemMode.mdx) | getSystemMode | `3.0` | — |
| [getTemperatureUnit.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getTemperatureUnit.mdx) | getTemperatureUnit | `2.1` | — |
| [getTimeFormat.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getTimeFormat.mdx) | getTimeFormat | `2.1` | — |
| [getWeightTarget.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getWeightTarget.mdx) | getWeightTarget | `2.0` | — |
| [getWeightUnit.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/settings/getWeightUnit.mdx) | getWeightUnit | `2.0` | — |

### `@zos/share-storage` — 3 个页面（`3.0` × 3）

跨小程序共享存储/文件系统的只读读取端（按 appId）：`FileSystem`/`LocalStorage`/`TypedStorage`，全部 `3.0`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [FileSystem.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/share-storage/FileSystem.mdx) | FileSystem | `3.0` | — |
| [LocalStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/share-storage/LocalStorage.mdx) | LocalStorage | `3.0` | — |
| [TypedStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/share-storage/TypedStorage.mdx) | TypedStorage | `3.0` | — |

### `@zos/storage` — 7 个页面（`2.0` × 3 / `3.0` × 4）

Device App 存储：`localStorage`/`sessionStorage` 单例与实例（`2.0`）、`LocalStorage` 实例/TypedStorage/Share*（`3.0`）；不是浏览器 `window.localStorage`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [localStorage-instance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/localStorage-instance.mdx) | localStorage | `2.0` | device:os.local_storage |
| [localStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/localStorage.mdx) | LocalStorage | `3.0` | device:os.local_storage |
| [sessionStorage-instance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/sessionStorage-instance.mdx) | sessionStorage | `2.0` | — |
| [sessionStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/sessionStorage.mdx) | SessionStorage | `2.0` | — |
| [ShareLocalStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/ShareLocalStorage.mdx) | ShareLocalStorage | `3.0` | device:os.local_storage |
| [ShareTypedStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/ShareTypedStorage.mdx) | ShareTypedStorage | `3.0` | — |
| [TypedStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/TypedStorage.mdx) | TypedStorage | `3.0` | — |

### `@zos/timer` — 2 个页面（`4.0` × 2）

系统级定时器 `createSysTimer`/`stopTimer`（API_LEVEL `4.0`）；可在 App Service 使用且不受熄屏影响。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [createSysTimer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/timer/createSysTimer.mdx) | createSysTimer | `4.0` | — |
| [stopTimer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/timer/stopTimer.mdx) | stopTimer | `4.0` | — |

### `@zos/transfer-file` — 1 个页面（`3.0` × 1）

设备/手机文件传输 `TransferFile`（API_LEVEL `3.0`）；Side Service 端另有 `transfer-file`。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [TransferFile.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/transfer-file/TransferFile.mdx) | TransferFile | `3.0` | — |

### `@zos/ui` — 60 个页面（`2.0` × 41 / `2.1` × 2 / `3.0` × 4 / `3.6` × 2 / `4.0` × 9 / `4.2` × 1 / `5.0` × 1）

Device App UI 核心：Widget 创建/属性/事件/动画（多数 `2.0`）、`setAlpha` 与 `PAGE_INDICATOR`（`2.1`）、Canvas/Keyboard/Picker 等（`3.0`）、Flex 布局与 getter/setter（`4.0`）、自定义键盘 `keyboard` API（`4.2`）、`LIST_VIEW`（`5.0`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [addEventListener.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/addEventListener.mdx) | widget.addEventListener(eventId, callback) | `2.0` | — |
| [addLayoutChild.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/addLayoutChild.mdx) | addLayoutChild() | `4.0` | — |
| [createDialog.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/createDialog.mdx) | createDialog(option) | `2.0` | — |
| [createWidget.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/createWidget.mdx) | createWidget(widgetId, option) | `2.0` | — |
| [deleteWidget.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/deleteWidget.mdx) | deleteWidget(widget) | `2.0` | — |
| [getAppWidgetSize.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/getAppWidgetSize.mdx) | getAppWidgetSize() | `2.0` | — |
| [getId.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/getId.mdx) | widget.getId() | `2.0` | — |
| [getImageInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/getImageInfo.mdx) | getImageInfo(img_path) | `2.0` | — |
| [getProperty.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/getProperty.mdx) | widget.getProperty(key) | `2.0` | — |
| [getRtlLayout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/getRtlLayout.mdx) | getRtlLayout() | `2.0` | — |
| [gettersetter.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/gettersetter.mdx) | gettersetter | `4.0` | — |
| [getTextLayout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/getTextLayout.mdx) | getTextLayout(text_string, options) | `2.0` | — |
| [getType.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/getType.mdx) | widget.getType() | `2.0` | — |
| [keyboard.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/keyboard.mdx) | keyboard API | `4.2` | — |
| [openInspector.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/openInspector.mdx) | openInspector | `4.0` | — |
| [redraw.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/redraw.mdx) | redraw() | `2.0` | — |
| [relayoutRtl.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/relayoutRtl.mdx) | relayoutRtl() | `2.0` | — |
| [removeEventListener.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/removeEventListener.mdx) | widget.removeEventListener(eventId, function) | `2.0` | — |
| [removeLayoutChild.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/removeLayoutChild.mdx) | removeLayoutChild(child) | `4.0` | — |
| [setAlpha.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/setAlpha.mdx) | widget.setAlpha(val) | `2.1` | — |
| [setAppWidgetSize.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/setAppWidgetSize.mdx) | setAppWidgetSize() | `2.0` | — |
| [setEnable.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/setEnable.mdx) | widget.setEnable() | `2.0` | — |
| [setLayoutParent.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/setLayoutParent.mdx) | setLayoutParent(parent) | `4.0` | — |
| [setProperty.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/setProperty.mdx) | widget.setProperty(propertyId, val) | `2.0` | — |
| [setStatusBarVisible.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/setStatusBarVisible.mdx) | setStatusBarVisible(visible) | `2.0` | — |
| [updateLayout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/updateLayout.mdx) | updateLayout() | `4.0` | — |
| [updateLayoutStyle.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/updateLayoutStyle.mdx) | updateLayoutStyle() | `4.0` | — |
| [updateStatusBarTitle.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/updateStatusBarTitle.mdx) | updateStatusBarTitle(title) | `2.0` | — |
| [widget/ARC.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/ARC.mdx) | ARC | `2.0` | — |
| [widget/BUTTON.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/BUTTON.mdx) | BUTTON | `2.0` | — |
| [widget/CANVAS.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CANVAS.mdx) | CANVAS | `3.0` | — |
| [widget/CHECKBOX_GROUP.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CHECKBOX_GROUP.mdx) | CHECKBOX_GROUP | `2.0` | — |
| [widget/CIRCLE.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CIRCLE.mdx) | CIRCLE | `2.0` | — |
| [widget/CYCLE_IMAGE_TEXT_LIST.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CYCLE_IMAGE_TEXT_LIST.mdx) | CYCLE_IMAGE_TEXT_LIST | `2.0` | — |
| [widget/CYCLE_LIST.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CYCLE_LIST.mdx) | CYCLE_LIST | `2.0` | — |
| [widget/DIALOG.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/DIALOG.mdx) | DIALOG | `2.0` | — |
| [widget/FILL_RECT.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/FILL_RECT.mdx) | FILL_RECT | `2.0` | — |
| [widget/GRADIENT_POLYLINE.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/GRADIENT_POLYLINE.mdx) | POLYLINE | `2.0` | — |
| [widget/GROUP.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/GROUP.mdx) | GROUP | `2.0` | — |
| [widget/HISTOGRAM.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/HISTOGRAM.mdx) | HISTOGRAM | `2.0` | — |
| [widget/IMG.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/IMG.mdx) | IMG | `2.0` | — |
| [widget/IMG_ANIM.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/IMG_ANIM.mdx) | IMG_ANIM | `2.0` | — |
| [widget/KEYBOARD.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/KEYBOARD.mdx) | KEYBOARD | `3.0` | — |
| [widget/LIST_VIEW.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/LIST_VIEW.mdx) | LIST_VIEW | `5.0` | — |
| [widget/PAGE_INDICATOR.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/PAGE_INDICATOR.mdx) | PAGE_INDICATOR | `2.1` | — |
| [widget/PAGE_SCROLLBAR.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/PAGE_SCROLLBAR.mdx) | PAGE_SCROLLBAR | `3.0` | — |
| [widget/PICK_DATE.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/PICK_DATE.mdx) | PICK_DATE | `2.0` | — |
| [widget/PICKER.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/PICKER.mdx) | PICKER | `3.0` | — |
| [widget/QRCODE.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/QRCODE.mdx) | QRCODE | `2.0` | — |
| [widget/RADIO_GROUP.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/RADIO_GROUP.mdx) | RADIO_GROUP | `2.0` | — |
| [widget/SCROLL_LIST.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/SCROLL_LIST.mdx) | SCROLL_LIST | `2.0` | — |
| [widget/SLIDE_SWITCH.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/SLIDE_SWITCH.mdx) | SLIDE_SWITCH | `2.0` | — |
| [widget/SPORT_DATA.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/SPORT_DATA.mdx) | SPORT_DATA | `3.6` | — |
| [widget/STROKE_RECT.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/STROKE_RECT.mdx) | STROKE_RECT | `2.0` | — |
| [widget/SYSTEM_KEYBOARD.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/SYSTEM_KEYBOARD.mdx) | SYSTEM_KEYBOARD | `4.0` | — |
| [widget/TEXT.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/TEXT.mdx) | TEXT | `2.0` | — |
| [widget/TIME_PICKER.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/TIME_PICKER.mdx) | TIME_PICKER | `3.6` | — |
| [widget/VIEW_CONTAINER.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/VIEW_CONTAINER.mdx) | VIEW_CONTAINER | `2.0` | — |
| [widget/VIRTUAL_CONTAINER.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/VIRTUAL_CONTAINER.mdx) | VIRTUAL_CONTAINER | `4.0` | — |
| [widgetAnimations.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widgetAnimations.mdx) | Widget Animation | `2.0` | — |

### `@zos/user` — 2 个页面（`2.0` × 1 / `3.0` × 1）

用户资料 `getProfile`（`2.0`，`data:user.info`）与健康数据写入 `addHealthData`（`3.0`，`data:user.health`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [addHealthData.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/user/addHealthData.mdx) | addHealthData | `3.0` | data:user.health |
| [getProfile.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/user/getProfile.mdx) | getProfile | `2.0` | data:user.info |

### `@zos/utils` — 10 个页面（`2.0` × 4 / `4.0` × 2 / `5.0` × 4）

`assets`/`EventBus`/`log`/`px`（`2.0`）、`bufferToString`/`stringToBuffer`（`4.0`）、`valueToBuffer`/`bufferToValue`/`cborEncode`/`cborDecode`（`5.0`）。

| 页面（官方相对 `newAPI/`） | 标题 | API_LEVEL | 权限码 |
| --- | --- | --- | --- |
| [assets.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/assets.mdx) | assets | `2.0` | — |
| [bufferToString.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/bufferToString.mdx) | bufferToString | `4.0` | — |
| [bufferToValue.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/bufferToValue.mdx) | bufferToValue | `5.0` | — |
| [cborDecode.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/cborDecode.mdx) | cborDecode | `5.0` | — |
| [cborEncode.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/cborEncode.mdx) | cborEncode | `5.0` | — |
| [EventBus.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/EventBus.mdx) | EventBus | `2.0` | — |
| [log.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/log.mdx) | log | `2.0` | — |
| [px.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/px.mdx) | px | `2.0` | — |
| [stringToBuffer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/stringToBuffer.mdx) | stringToBuffer | `4.0` | — |
| [valueToBuffer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/utils/valueToBuffer.mdx) | valueToBuffer | `5.0` | — |

## 5. 权限码速查（页面 `permission code:` 共 24 个权限码 / 36 个页面）

权限码必须写入 `app.json` 的 `permissions` 数组；安装时由系统弹窗请求用户同意（`docs/guides/framework/device/permission.md`）。动态权限 `queryPermission`/`requestPermission` 属 `@zos/app`（`3.0`）。下表仅涵盖页面显式标注 `permission code:` 的 36 页：

| 权限码 | 页面数 | 对应 API 页面 |
| --- | --- | --- |
| `data:os.device.info` | 2 | [device/getDataDiskInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/device/getDataDiskInfo.mdx)、[device/getDeviceInfo.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/device/getDeviceInfo.mdx) |
| `data:user.hd.body_temp` | 1 | [sensor/BodyTemperature.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/BodyTemperature.mdx) |
| `data:user.hd.calorie` | 1 | [sensor/Calorie.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Calorie.mdx) |
| `data:user.hd.distance` | 1 | [sensor/Distance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Distance.mdx) |
| `data:user.hd.fat_burning` | 1 | [sensor/FatBurning.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/FatBurning.mdx) |
| `data:user.hd.heart_rate` | 1 | [sensor/HeartRate.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/HeartRate.mdx) |
| `data:user.hd.pai` | 1 | [sensor/Pai.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Pai.mdx) |
| `data:user.hd.sleep` | 1 | [sensor/Sleep.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Sleep.mdx) |
| `data:user.hd.spo2` | 1 | [sensor/BloodOxygen.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/BloodOxygen.mdx) |
| `data:user.hd.stand` | 1 | [sensor/Stand.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Stand.mdx) |
| `data:user.hd.step` | 1 | [sensor/Step.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Step.mdx) |
| `data:user.hd.stress` | 1 | [sensor/Stress.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Stress.mdx) |
| `data:user.hd.workout` | 2 | [app-access/getSportData.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-access/getSportData.mdx)、[sensor/Workout.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Workout.mdx) |
| `data:user.health` | 1 | [user/addHealthData.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/user/addHealthData.mdx) |
| `data:user.info` | 1 | [user/getProfile.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/user/getProfile.mdx) |
| `device:os.accelerometer` | 1 | [sensor/Accelerometer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Accelerometer.mdx) |
| `device:os.alarm` | 3 | [alarm/cancel.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/alarm/cancel.mdx)、[alarm/getAllAlarms.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/alarm/getAllAlarms.mdx)、[alarm/set.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/alarm/set.mdx) |
| `device:os.barometer` | 1 | [sensor/Barometer.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Barometer.mdx) |
| `device:os.bg_service` | 5 | [app-service/exit.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/exit.mdx)、[app-service/getAllAppServices.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/getAllAppServices.mdx)、[app-service/start.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/start.mdx)、[app-service/stop.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/app-service/stop.mdx)、[global/AppService.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/global/AppService.mdx) |
| `device:os.compass` | 1 | [sensor/Compass.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Compass.mdx) |
| `device:os.geolocation` | 1 | [sensor/Geolocation.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Geolocation.mdx) |
| `device:os.gyroscope` | 1 | [sensor/Gyroscope.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/sensor/Gyroscope.mdx) |
| `device:os.local_storage` | 3 | [storage/localStorage-instance.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/localStorage-instance.mdx)、[storage/localStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/localStorage.mdx)、[storage/ShareLocalStorage.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/storage/ShareLocalStorage.mdx) |
| `device:os.notification` | 3 | [notification/cancel.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/notification/cancel.mdx)、[notification/getAllNotifications.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/notification/getAllNotifications.mdx)、[notification/notify.mdx](official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/notification/notify.mdx) |

其它官方示例/文档出现、但不在上述 36 个 API 页 `permission code:` 中的权限字符串（使用时以对应页面/示例为准，不要臆造）：

- `device:os.ble`：`application/3.0/3.0-feature/app.json`、`application/3.0/download/app.json` 等 BLE 示例声明；`ble/*.mdx` 页面未标 `permission code:`。
- `device:os.input.method`：`application/4.2/simple-keyboard/app.json`、`application/4.2/t9-keyboard/app.json` 声明（自定义键盘，`minVersion: 4.2`）；`ui/keyboard.mdx` 未标 `permission code:`。
- `event:*`：`application/3.0/3.0-feature/app.json` 声明 `event:os.bp.*`、`event:os.health.*`、`event:os.weather.*`、`event:os.system.*`、`event:customize.test` 等（System Event）；见 `docs/guides/framework/device/system-event.md`。
- `gps`：仅见 `watchface/1.0/*/app.json` 旧表盘示例（1.0 配置）；2.0+ 定位权限为 `device:os.geolocation`。

## 6. 官方 Samples 全量索引（33 个项目）

> 根目录：`official-samples/zeppos-samples/`。所有示例 README 提醒：**使用前替换 `app.json` 中的 `appId`**。目录版本号 ≠ API_LEVEL 保证；以各 `app.json` 的 `runtime.apiVersion` 与代码所用 API 的 API_LEVEL 为准。

### 6.1 Application（24 个：1.0×4、2.0×6、3.0×7、4.0×5、4.2×2）

#### `application/1.0/hello-world`

- 官方路径：[official-samples/zeppos-samples/application/1.0/hello-world](official-samples/zeppos-samples/application/1.0/hello-world)
- 配置：`configVersion: v2`；minVersion `1.0.0`；modules `page`；permissions `[]`；3 targets（gtr3/gtr3-pro/gts3）
- 真实功能：旧版 Hello World：按机型分别提供 GTR 3 / GTR 3 Pro / GTS 3 页面与样式；`onCreate`/`onDestroy` 日志示例。
- 关键文件：`app.js`、`page/{gtr3,gtr3-pro,gts3}/home/index.page.js`、`index.style.js`、`utils/index.js`
- 导入模块：`i18n`（旧全局 i18n，无 `@zos/*`）

#### `application/1.0/calories`

- 官方路径：[official-samples/zeppos-samples/application/1.0/calories](official-samples/zeppos-samples/application/1.0/calories)
- 配置：`configVersion: v2`；minVersion `1.0.0`；modules `page`；permissions `[]`；3 targets
- 真实功能：旧版卡路里换算食物应用：GTR 3 / GTS 3 页面、食物列表、`utils/storage.js` 以文件持久化选择；读取卡路里并换算食物。
- 关键文件：`app.js`、`page/gtr-3/{index,food-list}.js`、`page/gts-3/{index,food-list}.js`、`utils/storage.js`、`utils/styles*.js`、`utils/constants.js`
- 导入模块：`i18n`（旧 API，无 `@zos/*`）

#### `application/1.0/todo-list`

- 官方路径：[official-samples/zeppos-samples/application/1.0/todo-list](official-samples/zeppos-samples/application/1.0/todo-list)
- 配置：`configVersion: v2`；minVersion `1.0.0`；modules `page`/`app-side`/`setting`；permissions `[]`；3 targets
- 真实功能：旧版待办清单：Device 页面 + Side Service + Settings App，含 `shared/message.js` 通信封装及 polyfill（`buffer`/`promise`/`setTimeout` 等）。
- 关键文件：`app.js`、`page/gtr-3/home/index.page.js` + `index.style.js`、`app-side/index.js`、`setting/index.js`、`shared/*`
- 导入模块：`i18n`（旧全局；通信 helper 为仓库内文件）

#### `application/1.0/fetch-api`

- 官方路径：[official-samples/zeppos-samples/application/1.0/fetch-api](official-samples/zeppos-samples/application/1.0/fetch-api)
- 配置：`configVersion: v2`；minVersion `1.0.0`；modules `page`/`app-side`；permissions `[]`；1 target
- 真实功能：旧版网络请求链路：Device 通过 `shared/message.js` 请求 Side Service，Side `fetch` 网络数据；内含 `shared/promise.js`、`setTimeout.js`、`buffer.js` 等兼容实现。
- 关键文件：`app.js`、`pages/index.js`、`app-side/index.js`、`shared/{message,message-side,promise,setTimeout,buffer,fs,device-polyfill}.js`
- 导入模块：无 `@zos/*`/npm 导入（全为旧全局 API + 仓库内 helper）

#### `application/2.0/hello-world`

- 官方路径：[official-samples/zeppos-samples/application/2.0/hello-world](official-samples/zeppos-samples/application/2.0/hello-world)
- 配置：`configVersion: v2`；minVersion `2.0`；modules `page`；permissions `data:os.device.info`、`device:os.local_storage`；2 targets（gtr/gts）
- 真实功能：2.0 新模块化 API 的最小页面示例，含 GTR/GTS 页面与样式，演示 `@zos/device`、`@zos/ui`、`@zos/i18n`、`@zos/utils`。
- 关键文件：`app.js`、`page/gtr/home/index.page.js` + `index.style.js`、`page/gts/home/index.page.js` + `index.style.js`、`utils/index.js`
- 导入模块：`@zos/device`、`@zos/i18n`、`@zos/ui`、`@zos/utils`

#### `application/2.0/calories`

- 官方路径：[official-samples/zeppos-samples/application/2.0/calories](official-samples/zeppos-samples/application/2.0/calories)
- 配置：`configVersion: v2`；minVersion `2.0`；modules `page`/`app-widget`/`secondary-widget`；permissions `data:os.device.info`、`device:os.local_storage`、`data:user.hd.calorie`；1 target（gts）
- 真实功能：2.0 版 Calories：读取每日卡路里并换算食物；含 App Widget（快捷卡片）与 SecondaryWidget 入口；演示 `@zos/router`、`@zos/sensor`、`@zos/storage`。
- 关键文件：`app.js`、`page/gts/*`、`app-widget/index.js`、`secondary-widget/index.js`、`utils/storage.js`、`utils/styles*.js`、`utils/constants.js`
- 导入模块：`@zos/device`、`@zos/i18n`、`@zos/router`、`@zos/sensor`、`@zos/storage`、`@zos/ui`、`@zos/utils`（无 `package.json`/npm 依赖）

#### `application/2.0/fetch-api`

- 官方路径：[official-samples/zeppos-samples/application/2.0/fetch-api](official-samples/zeppos-samples/application/2.0/fetch-api)
- 配置：`configVersion: v2`；minVersion `2.0`；modules `page`/`app-side`；permissions `data:os.device.info`、`device:os.local_storage`；1 target
- 真实功能：2.0 版 FetchAPI：Device 页面经 BLE 消息（`shared/message.js`）向 Side Service 发起请求，Side 端 `fetch` 返回数据；Device 端导入 `shared/device-polyfill.js`（`es6-promise`）。
- 关键文件：`app.js`、`pages/index.js`、`app-side/index.js`、`shared/{message,message-side,device-polyfill,es6-promise}.js`
- 导入模块：`@zos/app`、`@zos/ble`、`@zos/device`、`@zos/ui`、`@zos/utils`（`vertx` 仅出现在 `shared/es6-promise.js` 特性探测中）

#### `application/2.0/todo-list`

- 官方路径：[official-samples/zeppos-samples/application/2.0/todo-list](official-samples/zeppos-samples/application/2.0/todo-list)
- 配置：`configVersion: v2`；minVersion `2.0`；modules `page`/`app-side`/`setting`；permissions `data:os.device.info`、`device:os.local_storage`；1 target（gts）
- 真实功能：2.0 版 ToDoList：Device（`SCROLL_LIST`）+ Settings App + Side Service 完整通信；Settings App 用 `props.settingsStorage` 读写待办，通信由仓库内 `shared/message.js`/`message-side.js` 封装；Device 端用 `shared/device-polyfill.js`。
- 关键文件：`app.js`、`page/home/index.page.js` + `index.style.js`、`app-side/index.js`、`setting/index.js`、`shared/*`、另有未在 `app.json` target 注册的 `secondary-widget/index.js`
- 导入模块：`@zos/app`、`@zos/ble`、`@zos/device`、`@zos/i18n`、`@zos/storage`、`@zos/ui`、`@zos/utils`、`i18n`（无 `package.json`/ZML 依赖；通信 helper 在 `shared/`）

#### `application/2.0/showcase`

- 官方路径：[official-samples/zeppos-samples/application/2.0/showcase](official-samples/zeppos-samples/application/2.0/showcase)
- 配置：`configVersion: v2`；minVersion `2.1.0`（目录名 2.0）；modules `page`；permissions 12 个（`data:os.device.info`、10 个健康数据权限、`device:os.geolocation`）；1 target（gt4）
- 真实功能：2.0 API 功能陈列：`config/tree.js` 列出 19 个 UI Widget、11 个传感器、5 个交互、1 个路由演示（共 36 个演示页 + 首页 `page/index.js` = 37 个页面 JS）；52 个 JS 文件。
- 关键文件：`app.js`、`page/index.js`、`config/tree.js`、`page/ui/widget/*.js`、`page/sensor/*.js`、`page/interaction/*.js`、`page/router/set_launch_app_timeout.js`、`utils/*`
- 导入模块：`@zos/device`、`@zos/interaction`、`@zos/router`、`@zos/sensor`、`@zos/ui`、`@zos/utils`；依赖 `@zeppos/device-types ^2.0.0`（页面内按需导入更多模块）

#### `application/2.0/post-health-data`

- 官方路径：[official-samples/zeppos-samples/application/2.0/post-health-data](official-samples/zeppos-samples/application/2.0/post-health-data)
- 小程序根目录：[application/2.0/post-health-data/MiniProgram](official-samples/zeppos-samples/application/2.0/post-health-data/MiniProgram)（`app.json` 在 `MiniProgram/` 下）
- 配置：`configVersion: v2`；minVersion `2.0.0`；modules `page`/`app-side`/`setting`；permissions `data:user.hd.sleep`、`data:os.device.info`；15 targets（应用目录在 `MiniProgram/`）；同类另有顶层 `Server/`（Node.js Koa + MongoDB）
- 真实功能：完整健康数据上报链路：Device 读睡眠数据 → ZML 请求 → Side 写入 `settingsStorage` → Settings App 触发/展示 → Side 向 `http://localhost:4080/sleep` POST。`Server/` 只是服务端演示，**不能当设备 API**。
- 关键文件：`MiniProgram/app.js`、`page/index.js`、`app-side/index.js`、`setting/index.js`、`utils/config.js`、`Server/{app.js,package.json}`
- 导入模块：MiniProgram：`@zeppos/zml`（`base-*`、`2.0/module/messaging/plugin/*`）、`@zos/device`、`@zos/interaction`、`@zos/sensor`、`@zos/ui`、`@zos/utils`、`i18n`；依赖 `@zeppos/zml ^0.0.22`、`@zeppos/device-types ^2.0.0`；`Server` 依赖 `koa`/`@koa/bodyparser`/`koa-router`/`mongodb`（仅服务端）

#### `application/3.0/hello-world`

- 官方路径：[official-samples/zeppos-samples/application/3.0/hello-world](official-samples/zeppos-samples/application/3.0/hello-world)
- 配置：`configVersion: v3`；minVersion `3.0`；modules `page`；permissions `data:os.device.info`、`device:os.local_storage`；1 target，platforms `[{st:'r'}]`
- 真实功能：3.0 新屏幕适配 Hello World：`zosLoader:./index.page.[pf].layout.js` 选择 `r`/`s` 布局，配合 `px()`。
- 关键文件：`app.js`、`page/gt/home/index.page.js`、`page/gt/home/index.page.r.layout.js`、`index.page.s.layout.js`、`utils/index.js`
- 导入模块：`@zos/device`、`@zos/i18n`、`@zos/ui`、`@zos/utils`、`zosLoader:` 布局；依赖 ZML `^0.0.9`、`@zeppos/device-types ^3.0.0`

#### `application/3.0/calories`

- 官方路径：[official-samples/zeppos-samples/application/3.0/calories](official-samples/zeppos-samples/application/3.0/calories)
- 配置：`configVersion: v3`；minVersion `3.0`；modules `page`；permissions `data:os.device.info`、`device:os.local_storage`、`data:user.hd.calorie`；1 target
- 真实功能：3.0 版 Calories（新屏幕适配 + 页面跳转 + 数据持久化）：卡路里读取并换算食物；使用 `@zos/fs` 持久化，配合 `zosLoader:` 布局。
- 关键文件：`app.js`、`page/gt/{index,food-list}.js` 及 `*.r.layout.js`/`*.s.layout.js`、`utils/{storage,styles,constants}.js`
- 导入模块：`@zos/device`、`@zos/fs`、`@zos/i18n`、`@zos/router`、`@zos/sensor`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.9`

#### `application/3.0/todo-list`

- 官方路径：[official-samples/zeppos-samples/application/3.0/todo-list](official-samples/zeppos-samples/application/3.0/todo-list)
- 配置：`configVersion: v3`；minVersion `3.0`；modules `page`/`app-side`/`setting`；permissions `data:os.device.info`、`device:os.local_storage`；1 target
- 真实功能：3.0 版 ToDoList：Device + Settings App + Side Service 全链路；使用 `@zeppos/zml/base-*`、`@zos/fs` 与 `zosLoader:` 布局；Settings App 用 `i18n` 的 `gettext`。
- 关键文件：`app.js`、`page/home/index.page.js` + `*.r/s.layout.js`、`app-side/index.js`、`setting/index.js`、`utils/{fs,constants,index}.js`
- 导入模块：`@zeppos/zml`（`base-app`/`base-page`/`base-side`）、`@zos/device`、`@zos/fs`、`@zos/i18n`、`@zos/ui`、`@zos/utils`、`i18n`、`zosLoader:`；依赖 ZML `^0.0.9`

#### `application/3.0/fetch-api`

- 官方路径：[official-samples/zeppos-samples/application/3.0/fetch-api](official-samples/zeppos-samples/application/3.0/fetch-api)
- 配置：`configVersion: v3`；minVersion `3.0`；modules `page`/`app-side`；permissions `data:os.device.info`、`device:os.local_storage`；1 target
- 真实功能：3.0 网络请求示例：Device 用 `@zeppos/zml` 发出请求，Side Service 用 `fetch`（官方文档说明其网络返回值以 Promise 模拟，实际接口需按注释调整）；`r`/`s` 布局。
- 关键文件：`app.js`、`page/index.js`、`page/index.r.layout.js`、`page/index.s.layout.js`、`app-side/index.js`
- 导入模块：`@zeppos/zml`（`base-app`/`base-page`/`base-side`）、`@zos/device`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.9`

#### `application/3.0/3.0-feature`

- 官方路径：[official-samples/zeppos-samples/application/3.0/3.0-feature](official-samples/zeppos-samples/application/3.0/3.0-feature)
- 配置：`configVersion: v3`；minVersion `3.0`；modules `page`/`app-service`/`app-event`；permissions 25 个（System Event、通知、闹钟、传感器、后台服务、BLE 等）；1 target
- 真实功能：3.0 功能陈列：20 个页面（首页 + acc/alarm/newAlarm/bgService/ble/canvas/compass/gps/gyro/heart/notification/screen/sensor/sleep/spo2/stress/systemEvent/target/workout）；`app-service.services` 含 `time_service`、`system_event_service`，`app-event.path` 指向 `system_event_service`。
- 关键文件：`app.js`、`pages/*.js`、`app-service/{time_service,system_event_service}.js`、`libs/{ble,index,utils}.js`、`pages/*.r.layout.js`
- 导入模块：`@zos/alarm`、`@zos/app`、`@zos/app-service`、`@zos/ble`、`@zos/device`、`@zos/display`、`@zos/interaction`、`@zos/notification`、`@zos/router`、`@zos/sensor`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.9`

#### `application/3.0/notification`

- 官方路径：[official-samples/zeppos-samples/application/3.0/notification](official-samples/zeppos-samples/application/3.0/notification)
- 配置：`configVersion: v3`；minVersion `3.0`；modules `page`/`app-service`；permissions `data:os.device.info`、`device:os.notification`、`device:os.alarm`；1 target
- 真实功能：3.0 系统通知 + App Service 延时示例：页面触发通知/闹钟，`app-service/index.js`、`app-service/delay.js` 演示服务与延时；`zosLoader:` 布局。
- 关键文件：`app.js`、`page/index.js`、`page/index.r.layout.js`、`app-service/index.js`、`app-service/delay.js`、`utils/constants.js`
- 导入模块：`@zos/alarm`、`@zos/app`、`@zos/device`、`@zos/i18n`、`@zos/notification`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.9`

#### `application/3.0/download`

- 官方路径：[official-samples/zeppos-samples/application/3.0/download](official-samples/zeppos-samples/application/3.0/download)
- 配置：`configVersion: v3`；minVersion `3.0`；modules `page`/`app-side`；permissions `data:os.device.info`、`device:os.ble`；1 target
- 真实功能：3.0 下载/传输/转换示例：Side Service 用 ZML 处理 `fetch`、`downloadFile`、`transferFile`、`image.convert`，Device 页面与组件展示；Side 模块按 `fetch-module.js`、`file-download-module.js`、`file-transfer-module.js`、`image-convert-module.js` 拆分。
- 关键文件：`app.js`、`page/index.js`、`page/index.r.layout.js`、`app-side/index.js`、`app-side/{fetch-module,file-download-module,file-transfer-module,image-convert-module}.js`、`components/*`、`utils/*`
- 导入模块：`@zeppos/zml`（`base-app`/`base-page`/`base-side`）、`@zos/device`、`@zos/i18n`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.9`

#### `application/4.0/hello-world`

- 官方路径：[official-samples/zeppos-samples/application/4.0/hello-world](official-samples/zeppos-samples/application/4.0/hello-world)
- 配置：`configVersion: v3`；minVersion `4.0`；modules `page`；permissions `data:os.device.info`、`device:os.local_storage`；1 target
- 真实功能：4.0 版 Hello World（结构与 3.0 版相同，`minVersion: 4.0`）；新屏幕适配布局 `r`/`s`。
- 关键文件：`app.js`、`page/gt/home/index.page.js`、`page/gt/home/index.page.r.layout.js`、`index.page.s.layout.js`、`utils/index.js`
- 导入模块：`@zos/device`、`@zos/i18n`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.38`、`@zeppos/device-types ^3.0.0`

#### `application/4.0/calories`

- 官方路径：[official-samples/zeppos-samples/application/4.0/calories](official-samples/zeppos-samples/application/4.0/calories)
- 配置：`configVersion: v3`；minVersion `4.0`；modules `page`；permissions `data:os.device.info`、`device:os.local_storage`、`data:user.hd.calorie`；1 target
- 真实功能：4.0 版 Calories（与 3.0 结构相同，`minVersion: 4.0`）：卡路里换算食物、FS 持久化、页面跳转、`r`/`s` 布局。
- 关键文件：`app.js`、`page/gt/{index,food-list}.js` 及 `*.r/s.layout.js`、`utils/{storage,styles,constants}.js`
- 导入模块：`@zos/device`、`@zos/fs`、`@zos/i18n`、`@zos/router`、`@zos/sensor`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.38`

#### `application/4.0/todo-list`

- 官方路径：[official-samples/zeppos-samples/application/4.0/todo-list](official-samples/zeppos-samples/application/4.0/todo-list)
- 配置：`configVersion: v3`；minVersion `4.0`；modules `page`/`app-side`/`setting`；permissions `data:os.device.info`、`device:os.local_storage`；1 target
- 真实功能：4.0 版 ToDoList（与 3.0 结构相同，`minVersion: 4.0`）：Device + Settings App + Side Service 全链路、FS 持久化、ZML、`gettext`。
- 关键文件：`app.js`、`page/home/index.page.js` + `*.r/s.layout.js`、`app-side/index.js`、`setting/index.js`、`utils/{fs,constants,index}.js`
- 导入模块：`@zeppos/zml`（`base-app`/`base-page`/`base-side`）、`@zos/device`、`@zos/fs`、`@zos/i18n`、`@zos/ui`、`@zos/utils`、`i18n`、`zosLoader:`；依赖 ZML `^0.0.38`

#### `application/4.0/fetch-api`

- 官方路径：[official-samples/zeppos-samples/application/4.0/fetch-api](official-samples/zeppos-samples/application/4.0/fetch-api)
- 配置：`configVersion: v3`；minVersion `4.0`；modules `page`/`app-side`；permissions `data:os.device.info`、`device:os.local_storage`；1 target
- 真实功能：4.0 版 FetchAPI（与 3.0 结构相同，`minVersion: 4.0`）：Device 经 ZML 请求 Side Service，Side 调 `fetch`。
- 关键文件：`app.js`、`page/index.js`、`page/index.r.layout.js`、`page/index.s.layout.js`、`app-side/index.js`
- 导入模块：`@zeppos/zml`（`base-app`/`base-page`/`base-side`）、`@zos/device`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.38`

#### `application/4.0/4.0-feature`

- 官方路径：[official-samples/zeppos-samples/application/4.0/4.0-feature](official-samples/zeppos-samples/application/4.0/4.0-feature)
- 配置：`configVersion: v3`；minVersion `4.0`；modules `page`；permissions 25 个（`app.json` 中列出 System Event/通知/传感器/BLE 等，页面主要为 UI 测试）；1 target
- 真实功能：4.0 Flex 布局功能测试：`page/index.js` 用 `SCROLL_LIST` 导航；`TC_01` 用 `VIRTUAL_CONTAINER`/`GROUP`/`updateLayout`/`dumpLayout`/getter-setter（`btn.text = ...`）；`TC_02` 测试 `FILL_RECT`/按钮与 `deleteWidget` 后重排；`TC_03` 测试 `TEXT`/`IMG` 与 `align`/布局更新。
- 关键文件：`app.js`、`page/index.js` + `index.r.layout.js`、`page/TC/TC_01/index.js` + `index.r.layout.js`、`TC_02/index.js` + `index.r.layout.js`、`TC_03/index.js` + `index.r.layout.js`
- 导入模块：`@zos/device`、`@zos/router`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 ZML `^0.0.9`、`@zeppos/device-types ^3.0.0`

#### `application/4.2/simple-keyboard`

- 官方路径：[official-samples/zeppos-samples/application/4.2/simple-keyboard](official-samples/zeppos-samples/application/4.2/simple-keyboard)
- 配置：`configVersion: v3`；minVersion `4.2`；modules `page`/`data-widget`；permissions `device:os.input.method`、`data:os.device.info`；1 target；appId `1093161`（使用前替换）
- 真实功能：4.2 自定义输入法示例：`page/index.js` 为演示/设置页；`data-widget/index.page.js` 注册 `DataWidget` 实现拼音键盘 UI（`input-method-engine.js`、`pinyin-dict.js`、虚拟容器布局）。
- 关键文件：`app.js`、`page/index.js`、`data-widget/index.page.js`、`data-widget/{index.layout,input-method-engine,pinyin-dict}.js`、`data-widget/index.{r,s}.layout.js`
- 导入模块：`@zos/app`、`@zos/device`、`@zos/interaction`、`@zos/page`、`@zos/router`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 `@zeppos/device-types ^3.0.0`

#### `application/4.2/t9-keyboard`

- 官方路径：[official-samples/zeppos-samples/application/4.2/t9-keyboard](official-samples/zeppos-samples/application/4.2/t9-keyboard)
- 配置：`configVersion: v3`；minVersion `4.2`（compatible/target `4.0`）；modules `page`/`data-widget`；permissions `device:os.input.method`、`data:os.device.info`；1 target；appId `1095465`（使用前替换）
- 真实功能：4.2 T9 英文输入法示例：`pages/guidelines.js` 引导页；`data-widget/index.js` 为 `DataWidget` 输入法入口，内含 T9 引擎、字典、多击处理、输入框/候选/安全键盘等模块（共 16 个 JS）。
- 关键文件：`app.js`、`pages/guidelines.js`、`data-widget/index.js`、`data-widget/index.{r,s}.layout.js`、`data-widget/engine/{t9-engine,dictionary}.js`、`data-widget/modules/*`、`helpers/required.js`
- 导入模块：`@zos/app`、`@zos/device`、`@zos/interaction`、`@zos/page`、`@zos/router`、`@zos/sensor`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 `@zeppos/device-types ^3.0.0`；**无 Promise polyfill 直接使用 `Promise.resolve/new Promise` 与 `setTimeout`，与 JS Support 冲突，勿盲抄**

### 6.2 Watchface（5 个：1.0×4、3.0×1）

| Sample | 配置 | 真实功能/文件 | 导入与旧 API 差异 |
| --- | --- | --- | --- |
| [watchface/1.0/basketball](official-samples/zeppos-samples/watchface/1.0/basketball) | `configVersion: v2`；appType `watchface`；minVersion `1.0.0`；顶层 `module.watchface`/`platforms`（非 v3 targets）；permissions `['gps']` | 官方 GTR 3 Pro 在线表盘示例（篮球主题）；`app.js` + 表盘页面/资源，`shared/{buffer,device-polyfill,global,js-module,logger,setTimeout}.js` 旧兼容 helper | 无 `@zos/*`/ESM 包导入；使用旧 `hm*` API 与 polyfill，**仅作旧表盘参考，不要用于 2.0+ 新项目** |
| [watchface/1.0/color-world](official-samples/zeppos-samples/watchface/1.0/color-world) | 同上（config v2、minVersion 1.0.0、permissions `['gps']`） | 官方 GTR 3 Pro 在线彩色表盘示例；`app.js` + 表盘页面/资源 + `shared/*` 旧 helper | 无 `@zos/*` 导入；旧 `hm*` API + polyfill |
| [watchface/1.0/simple](official-samples/zeppos-samples/watchface/1.0/simple) | `configVersion: v2`；appType `watchface`；minVersion `1.0.0`；permissions `['gps']`；**顶层 `module`/`platforms`，无 `targets`**；`appName` 为 `chatGPT-demo`（旧示例命名遗留） | 官方旧版 simple 表盘示例；仅 2 个 JS 文件（`app.js` 为打包产物风格，使用 `DeviceRuntimeCore`/`__$$hmAppManager$$__` 等旧运行时） | 无 `@zos/*`；属于构建产物风格旧示例，只能了解 1.0 表盘形态，**不可照抄到 v3 项目** |
| [watchface/1.0/timer](official-samples/zeppos-samples/watchface/1.0/timer) | 同上（config v2、minVersion 1.0.0、permissions `['gps']`） | 官方 GTR 3 Pro 在线计时主题表盘；`app.js` + 表盘页面 + `shared/*` 旧 helper | 无 `@zos/*` 导入；旧 `hm*` API + polyfill |
| [watchface/3.0/timer](official-samples/zeppos-samples/watchface/3.0/timer) | `configVersion: v3`；minVersion `2.0`（目录名 3.0）；modules `watchface`；permissions `[]`；1 target（gtr-3-pro） | 新版表盘示例：`app.js` 与 `watchface/gtr-3-pro/index.js`、`watchface/round/index.js` 两个表盘入口，使用 `@zos/app`、`@zos/ui`、`@zos/utils` | 导入模块：`@zos/app`、`@zos/ui`、`@zos/utils`；**目录名 3.0 但 `minVersion` 是 2.0，兼容性看 API_LEVEL** |

### 6.3 Workout Extension（4 个，目录 `workout-extensions/3.5/`；`app.json` 均 `minVersion` 3.6）

| Sample | 配置 | 真实功能/文件 | 导入模块与说明 |
| --- | --- | --- | --- |
| [workout-extensions/3.5/empty](official-samples/zeppos-samples/workout-extensions/3.5/empty) | `configVersion: v3`；appType `app`；minVersion/compatible/target `3.6`；modules `data-widget`；permissions `[]`；appId `1047460` | 最小运动扩展骨架：`app.js` + `data-widget/common/index.js` + `index.{r,s}.layout.js` | 无外部导入；`DataWidget` 为全局构造器（API_LEVEL `3.6`） |
| [workout-extensions/3.5/running-data-assistant](official-samples/zeppos-samples/workout-extensions/3.5/running-data-assistant) | 同上结构；appId `1047459` | 跑步数据助手：`data-widget/common/index.js` 用 `@zos/sensor` 读取数据、`@zos/ui` 布局、`@zos/utils`；`r`/`s` 布局 | `@zos/sensor`、`@zos/ui`、`@zos/utils`、`zosLoader:`；依赖 `@zeppos/device-types ^3.0.0` |
| [workout-extensions/3.5/running-pace-master](official-samples/zeppos-samples/workout-extensions/3.5/running-pace-master) | 同上结构；appId `1047460` | 配速大师：`data-widget/common/index.js` 纯 `@zos/ui`/`@zos/utils` 布局与交互展示 | `@zos/ui`、`@zos/utils`；依赖 `@zeppos/device-types ^3.0.0` |
| [workout-extensions/3.5/running-pace-master-with-side-service](official-samples/zeppos-samples/workout-extensions/3.5/running-pace-master-with-side-service) | 同上 + modules `data-widget`/`app-side`；appId `1047460` | 配速大师 + Side Service 通信：`app.js`、`data-widget/common/index.js`、`app-side/index/index.js` | `@zeppos/zml`（`base-app`/`base-page`/`base-side`）、`@zos/ui`、`@zos/utils`；依赖 `@zeppos/zml ^0.0.25`、`@zeppos/device-types ^3.0.0` |

### 6.4 Samples 中的旧 API / 版本差异（生成代码时不要盲抄）

| 差异 | 旧写法/现象 | 当前应使用 | 依据 |
| --- | --- | --- | --- |
| 配置版本 | 1.0/2.0 示例用 `configVersion: v2`、`targets.*.platforms[].deviceSource`；`watchface/1.0/*` 甚至使用顶层 `module`/`platforms`，无 `targets` | 新项目用 `configVersion: v3`、`runtime.apiVersion`、`platforms:[{st,sr,dw?}]`、`targets.*.module` | `app-json.mdx`、`application/1.0`、`watchface/1.0/simple/app.json` |
| 模块 API | 1.0 项目（application/watchface）无 `@zos/*` ESM 导入，使用 `hmUI`/`hmSensor`/`hmSetting`/`hmFS`/`timer` 等旧 API 与 `shared/device-polyfill.js` | 2.0+ 使用 `import { ... } from '@zos/*'`；旧表盘参考 `docs/watchface/api/` | `guides/version-info/new-api.md`、`application/1.0/*`、`watchface/1.0/*` |
| Canvas 示例 | `application/3.0/3.0-feature/pages/canvas.js` 用 `import hmUI from '@zos/ui'`、`hmUI.createWidget(hmUI.widget.CANVAS, ...)`、`drawFill`（当前 `CANVAS.mdx` 无此方法）与 `hmUI.event.*` | 按当前 `CANVAS.mdx`：`import { createWidget, widget, event } from '@zos/ui'`，方法 `drawRect`/`strokeRect` 等（详见 `core/canvas.md` §4） | `CANVAS.mdx`、`3.0-feature/pages/canvas.js` |
| Promise polyfill | `2.0/todo-list`、`2.0/fetch-api`、`1.0` 示例带 `shared/device-polyfill.js`（`ES6Promise.polyfill()`） | 普通 Device App 代码不假设原生 Promise；参考 `core/javascript-support.md` §2.1。注意 `4.2/t9-keyboard` 直接使用 `Promise` 属官方冲突反例 | `device/js-support.md`、`2.0/todo-list/shared/device-polyfill.js`、`4.2/t9-keyboard/data-widget/engine/t9-engine.js` |
| 定时器 | 旧示例/3.0 Canvas、4.2 键盘使用 `setTimeout`/`setInterval` | Device App 全局定时器标 `PARTIAL`（JS Support 冲突）；App Service 禁用，改用 `@zos/timer`（4.0+） | `device/js-support.md`、`global/setTimeout.mdx`、`app-service.md` |
| 示例目录名 ≠ 兼容版本 | `application/2.0/showcase` 的 `minVersion` 是 `2.1.0`；`watchface/3.0/timer` 的 `minVersion` 是 `2.0`；`workout-extensions/3.5/*` 的 `minVersion` 是 `3.6`；`application/4.2/*` 的 `compatible/target` 是 `4.0` | 只看 `app.json` 的 `runtime.apiVersion` 与 API 页 API_LEVEL | 各示例 `app.json`、`compatibility.md` |
| `MiniProgram/` 与 `Server/` | `2.0/post-health-data` 根下 `Server/` 是 Node.js Koa + MongoDB 服务端演示（`fetch` 目标 `localhost:4080/sleep`） | 只把 `MiniProgram/` 当 Zepp OS 小程序参考；不要把 Koa/Mongo/Node API 写进设备端代码 | 官方示例目录与 `Server/package.json` |
| 通信 helper 与 ZML | 2.0 示例在 `shared/message.js` 自带 BLE 封装（并配 `device-polyfill`）；3.0/4.0 示例依赖 `@zeppos/zml`（`^0.0.9` / `^0.0.38`），workout 示例依赖 `^0.0.25` | 按项目选择官方示例同款方式；ZML 是官方 GitHub 库（`https://github.com/zepp-health/zml`），非 `@zos/*` 核心模块，需按项目版本安装并核对 API | `shared/message.js`、各 `package.json`、`guides/best-practice/bluetooth-communication.mdx` |

