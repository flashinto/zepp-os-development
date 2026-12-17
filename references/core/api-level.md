# API_LEVEL 与版本兼容性（api-level）

> 官方依据：`references/official-docs/zeppos-docs/docs/guides/framework/device/compatibility.md`、`docs/reference/app-json.mdx`、`docs/guides/version-info/new-features-{21,30,35,40,42,50}.md`、`docs/reference/related-resources/device-list.mdx`、`docs/reference/device-app-api/newAPI/**`。
>
> **唯一原则：按 `API_LEVEL` 判断兼容性，不按 Zepp OS 版本号、固件版本号或设备发布时间推断。**

## 1. API_LEVEL 是什么

| 项目 | 官方定义 | 状态 | 依据 |
| --- | --- | --- | --- |
| 定义 | `API_LEVEL` 表示某个固件版本上 JS API 可用性的保证，取值 `[primary].[secondary]` 字符串，如 `2.0`、`3.6`、`4.2`、`5.0` | `SUPPORTED`（Device App JS API 兼容性机制） | `compatibility.md:14-16` |
| 引入版本 | Zepp OS 2.0 引入 API_LEVEL 兼容方案；从 2.0 起所有 JS API 文档顶部标 API_LEVEL，参数/字段也可单独标 API_LEVEL | `SUPPORTED`（Zepp OS 2.0+） | `compatibility.md:12,26-32` |
| 比较规则 | 从左到右比较主版本与次版本数值：`3.1 > 3.0 > 2.98 > 2.1 > 2.0`；按数值比较，不是字符串字典序 | `SUPPORTED`（规则） | `compatibility.md:20-24` |
| 向后兼容保证 | 后续固件支持 API_LEVEL 并保证向后兼容：新 API_LEVEL 兼容旧 API_LEVEL 的 JS API | `SUPPORTED`（官方保证） | `compatibility.md:74` |
| 1.0 设备 | Zepp OS 1.0 设备**不支持 API_LEVEL**；用 2.0 JS API 开发的 Mini Program 无法在 1.0 设备运行，应用市场也不会向 1.0 设备分发指定 API_LEVEL 的小程序 | `UNSUPPORTED`（1.0 设备不支持 API_LEVEL） | `compatibility.md:54-56,70-72` |
| 实际设备值 | 设备表列的是 `Latest API_LEVEL`（最新值），不是所有在售/已售固件的当前值；真机查询以 Zepp App 的 Device information 为准，或设备端 `getSystemInfo().minAPI` | `PARTIAL`（表中最新值 ≠ 每台固件实际值） | `device-list.mdx:10-45`、`compatibility.md:46-52`、`settings/getSystemInfo.mdx` |

## 2. 声明最低 API_LEVEL

在 `app.json` 的 `runtime.apiVersion.minVersion` 配置小程序最低支持 API_LEVEL（`compatibility.md:40-44`；`app-json.mdx:86-111`）：

```json
{
  "configVersion": "v3",
  "runtime": {
    "apiVersion": {
      "minVersion": "3.0",
      "compatible": "2.0",
      "target": "3.0"
    },
    "type": 0
  }
}
```

- `minVersion`：最低 API_LEVEL，必填；低于该值不可安装/升级（`app-json.mdx:94`；`compatibility.md:44`）。`minVersion: "2.0"` 表示可在 API_LEVEL ≥ 2.0 的固件运行。状态 `SUPPORTED`。
- `compatible`、`target`：可选；官方示例中为兼容/目标 SDK 版本字符串（`app-json.mdx:95-96`）。状态 `SUPPORTED`。
- 代码中使用的**最高 API_LEVEL API** 决定 `minVersion` 的下限：例如用了 `SPORT_DATA`（`3.6`）就应把 `minVersion` 设为 `3.6`，而不是按目录名 `3.5` 写 `3.5`。
- 官方示例 `application/4.2/simple-keyboard` 与 `t9-keyboard` 的 `runtime.apiVersion` 为 `minVersion: "4.2"`、`compatible/target: "4.0"`（直接来自其 `app.json`）。状态 `SUPPORTED`（官方示例配置）。

## 3. 运行时查询 API_LEVEL

官方提供 `@zos/settings` 的 `getSystemInfo()`（API_LEVEL `2.1`），返回：

| 字段 | 含义 | API_LEVEL | 状态 |
| --- | --- | --- | --- |
| `minAPI` | 设备当前 API_LEVEL | 2.1 | `SUPPORTED`（Device App，API_LEVEL ≥ 2.1） |
| `osVersion` | Zepp OS 系统版本 | 2.1 | `SUPPORTED`（同上） |
| `firmwareVersion` | 设备固件版本 | 2.1 | `SUPPORTED`（同上） |

依据：`reference/device-app-api/newAPI/settings/getSystemInfo.mdx`。

注意：

- 该 API 自身要求 API_LEVEL `2.1`；在仅 `2.0` 的固件上不能假设可调用。若 `minVersion` 是 `2.0`，不要无条件调用 `getSystemInfo()`；官方 `compatibility.md:46-52` 仍建议通过 Zepp App 查询设备 API_LEVEL。对 `2.0` 设备的能力判断应通过构建配置/平台分发与文档 API_LEVEL 控制，而不是靠一个 2.1 才有的运行时接口。
- `getSystemInfo()` 返回的 `minAPI` 与 `getDeviceInfo()`（`2.0`）不是同一回事；`getDeviceInfo()` 提供屏幕与设备信息（`width`/`height` 等），不要把它当 API_LEVEL 查询。
- 状态：`getSystemInfo().minAPI` 为 `SUPPORTED`（API_LEVEL ≥ 2.1）；在 2.0 设备上查询 API_LEVEL 为 `UNVERIFIED`/由系统渠道确认。

安全用法示例（仅在 `minVersion >= 2.1` 或已确认设备 ≥ 2.1 时）：

```js
import { getSystemInfo } from '@zos/settings'

function parseApiLevel(value) {
  const [major, minor] = String(value).split('.').map(Number)
  return { major, minor }
}

function apiAtLeast(current, required) {
  const c = parseApiLevel(current)
  const r = parseApiLevel(required)
  return c.major !== r.major ? c.major > r.major : c.minor >= r.minor
}

const { minAPI } = getSystemInfo()
if (apiAtLeast(minAPI, '3.0')) {
  // 使用 API_LEVEL >= 3.0 的 API
}
```

> 上面比较函数只实现官方比较规则（按主/次版本数值从左到右比较）；不要用 `parseFloat` 或字符串比较（例如 `3.10` 这样的值需按数字段理解；官方 API_LEVEL 当前文档给到 `5.0`，示例用整数段解析）。

## 4. API_LEVEL 引入能力总表（按官方文档）

> 说明：这里按**文档标注的 API_LEVEL** 汇总关键能力。逐 API 的精确 API_LEVEL 见 `lookup-index.md` 的「全部 Device API 模块索引」。未在文档标注的能力不要推断。

| API_LEVEL | 官方引入/新增的关键能力（摘录） | 状态 | 依据 |
| --- | --- | --- | --- |
| 1.0 | 旧 Zepp OS 1.0 API（`hmUI`/`hmSensor`/`hmSetting`/`hmFS`/`timer` 等，旧文档 `versioned_docs/` 与 `docs/watchface/api/`）；**不支持 API_LEVEL**；2.0 新 API 不运行于 1.0 设备 | `PARTIAL`（仅旧项目/维护；新项目不用） | `compatibility.md:54-56,60-67`、`versioned_docs/`、`docs/watchface/api/` |
| 2.0 | 2.0 新 JS API 基线：`@zos/ui` 多数 Widget 与函数、`@zos/router` 多数、`@zos/fs` 全部、`@zos/interaction` 多数、`@zos/sensor` 健康传感器、`@zos/storage` localStorage/sessionStorage、`@zos/device`、`@zos/display` 多数、`@zos/settings` 多数、`@zos/user` getProfile、`@zos/ble` 基础、全局 `App`/`Page`/`getApp`/`getCurrentPage`/`Buffer`/`console`/`setTimeout`/`setInterval` 等（API 页标 `2.0`） | `SUPPORTED`（API_LEVEL ≥ 2.0） | `docs/guides/version-info/new-features.md`、`docs/reference/device-app-api/newAPI/**` 各页标注 |
| 2.1 | `Barometer`、`Geolocation` 传感器；`setScrollMode` 横向滚动模式；`pause/resetDropWristScreenOff`、`pause/resetPalmScreenOff`；`getSystemInfo`、`getTemperatureUnit`、`getTimeFormat`；UI `setAlpha`、`PAGE_INDICATOR` 等（以 API 页为准） | `SUPPORTED`（API_LEVEL ≥ 2.1） | `new-features-21.md`、`lookup-index.md` |
| 3.0 | App Service；新屏幕适配方案；Canvas Widget；音频播放/录制 `@zos/media`；BLE Master 模式 `mst*`；文件传输；Side Service 下载/图片转换；System Event；System Notification；`@zos/alarm`；`@zos/share-storage` 与存储实例/TypedStorage；`@zos/crypto`（AES/CRC/Digest/ECDSA/encryptKey）；新传感器 `Accelerometer`、`BodyTemperature`、`Compass`、`Gyroscope`、`Screen`、`Workout`、`WorldClock`；`AppService`、`DataWidget` 之外见下；`KEYBOARD`/`PAGE_SCROLLBAR`/`PICKER` 等 Widget；`checkSystemApp`、系统通知等 | `SUPPORTED`（API_LEVEL ≥ 3.0） | `new-features-30.md`、`lookup-index.md` |
| 3.5 | 官方 `new-features-35.md` 标题为 Zepp OS 3.5：Workout Extension（运动扩展）；UI/交互/传感器/BLE 增强（如 `BUTTON` 自定义字体、`createModal` 参数增强、`Screen.getLight`、`Buzzer`、`SystemSounds`、vibrator 多场景、`Time.onPerHourEnd` 等）。**注意：Workout Extension 相关 API 页与官方示例 `app.json` 多标 `3.6`**，详见 §5 冲突 | `PARTIAL`（概念文档标 3.5；相关 API/示例按 3.6 校验） | `new-features-35.md`、`workout-extension/intro.mdx`、各 API 页 |
| 3.6 | API 页标 `3.6` 的能力：`SPORT_DATA`、`TIME_PICKER`、`DataWidget`、`getSportData`（`@zos/app-access`）、`Buzzer`、`SystemSounds`、`router.getAppIdByName` 等；Workout Extension 示例 `minVersion/compatible/target` 均为 `3.6` | `SUPPORTED`（API_LEVEL ≥ 3.6，前提是设备支持对应能力） | `lookup-index.md`、`official-samples/workout-extensions/3.5/*/app.json` |
| 3.7 | 仅见设备表 `Latest API_LEVEL: 3.7`（如 Amazfit Balance）；官方 `version-info` 无 `new-features-37` 文档，具体新增能力未在本仓库说明 | `UNVERIFIED`（逐 API 以标注为准） | `device-list.mdx:30`、`docs/guides/version-info/` |
| 4.0 | Flex 布局相关 UI API（`addLayoutChild`、`removeLayoutChild`、`setLayoutParent`、`updateLayout`、`updateLayoutStyle`、`openInspector`）；Widget getter/setter；`VIRTUAL_CONTAINER`、`SYSTEM_KEYBOARD` Widget；`getPackageInfoById`、`getPerformance`；`bufferToString`/`stringToBuffer`；`@zos/timer` `createSysTimer`/`stopTimer` | `SUPPORTED`（API_LEVEL ≥ 4.0） | `new-features-40.md`、`lookup-index.md` |
| 4.2 | 自定义键盘 `keyboard` API（`@zos/ui`）与官方 `simple-keyboard`/`t9-keyboard` 示例（`minVersion: 4.2`，权限 `device:os.input.method`）；`new-features-42.md` 提到 Player `seek()`、`Workout.getWorkoutTrackNavInfo`、`getUserHrZoneSettings`、`getDeviceInfo().uuid` 等增强 | `SUPPORTED`（API_LEVEL ≥ 4.2，按各能力） | `new-features-42.md`、`guides/keyboard/`、`ui/keyboard.mdx`、`application/4.2/*/app.json` |
| 4.3 / 4.4 | 仅见设备表 `Latest API_LEVEL`（4.3：Cheetah 2 Ultra、Cheetah 2 Pro；4.4：Amazfit Balance 3、Balance Ultra、Bip Max）；官方 `version-info` 无 `new-features-43/44` 文档，未在本仓库说明新增能力 | `UNVERIFIED`（逐 API 以标注为准） | `device-list.mdx:12-21`、`docs/guides/version-info/` |
| 5.0 | `LIST_VIEW`（可组合列表项）；`@zos/utils` 二进制序列化：`valueToBuffer`/`bufferToValue`（应用本地持久化推荐）、`cborEncode`/`cborDecode`（CBOR 交换）；`@zos/crypto` `getRandomValues`（填充 `Uint8Array` 并返回同一对象）；`@zos/device` `getDataDiskInfo`（查询 `data://` 分区总/空闲/已用字节；先检查 `isSuccess`）；国际化固件优化（既有 i18n API 不变） | `SUPPORTED`（API_LEVEL ≥ 5.0） | `new-features-50.md`、`lookup-index.md` |

> 设备表另见 API_LEVEL 4.2/4.3/4.4 设备，但官方 `new-features` 只更新到 5.0；不要因为设备表出现 4.3/4.4 就推断某 API 存在，逐 API 的 API_LEVEL 才是依据。

## 5. 已知官方文档冲突与陷阱

| 冲突/陷阱 | 官方原文/现象 | 处理（写代码时） |
| --- | --- | --- |
| Workout Extension 版本号不一致 | `workout-extension/intro.mdx` 与 `new-features-35.md` 写「new feature of Zepp OS 3.5」；但 `workout-extensions/3.5/` 下 4 个官方示例 `app.json` 的 `runtime.apiVersion` 均为 `minVersion/compatible/target: "3.6"`；`SPORT_DATA`、`getSportData`、`DataWidget`、`Buzzer`、`SystemSounds` 等 API 页标 `3.6` | 以 `app.json` `minVersion: "3.6"` 与 API 页 `3.6` 为准；工作目录名 `3.5` 只是示例目录名；不要向用户声称 3.5 固件一定支持。状态 `PARTIAL`/按 3.6 校验 |
| 示例目录名与 `minVersion` 不一致 | `watchface/3.0/timer/app.json` 的 `minVersion/compatible/target` 均为 `2.0`（目录名 `3.0`）；`workout-extensions/3.5/*` 的 `minVersion` 为 `3.6` | 判断兼容性看 `app.json` 的 `runtime.apiVersion` 与 API 页，不看目录名 |
| `API_LEVEL` vs Zepp OS 版本 | `device-list.mdx` 同时有 `Latest API_LEVEL` 与 `Latest Zepp OS Version`，两者数值常不同（如 T-Rex 3：API_LEVEL `4.0`，Zepp OS `4.5`；Bip 5：API_LEVEL `2.1`，Zepp OS `2.1`；Cheetah Pro：API_LEVEL `3.6`，Zepp OS `3.5`） | 永远按 API_LEVEL；不要用 Zepp OS 版本号、发布日期推断 |
| API 页离线版本号漂移 | `new-features-30.md` 把 Geolocation 列为 3.0 新传感器，但 `Geolocation.mdx` 标 `Start from API_LEVEL 2.1`（`new-features-21.md` 也已列出 Geolocation） | 以 API 页顶部 `API_LEVEL` 与参数表版本列为准；版本总览页只作线索 |
| API 级与参数字段级版本不同 | 例：`openSync` 整体 `2.0`，其 `options.appId` 字段标 `3.0`（`fs/openSync.mdx`）；`getDeviceInfo` 整体 `2.0`，`uuid` 返回值 4.2 新增（`new-features-42.md`） | 用到某字段/返回值时还要检查该字段的 API_LEVEL；`docs/reference/device-app-api/newAPI/ui/` 与参数表均有版本列 |
| `minVersion` 文档示例与描述笔误 | `app-json.mdx:94` 的 `minVersion` 描述写「`v <= minVersion`, cannot be upgraded or installed」（原文如此），但 `compatibility.md:44` 明确：`minVersion: 2.0` 表示可在 API_LEVEL ≥ 2.0 固件运行 | 采用 `compatibility.md:44` 语义：固件 API_LEVEL ≥ 小程序 `minVersion` 才可运行；不要按笔误反向实现 |

## 6. 兼容性决策流程

1. 从 `lookup-index.md` 查目标 API 的 API_LEVEL、字段级 API_LEVEL、权限、运行环境。
2. 取所有使用 API 的最高 API_LEVEL，设置 `app.json` 的 `runtime.apiVersion.minVersion`（及 `compatible`/`target`，若项目需要）。
3. 若目标是低版本设备（如 API_LEVEL `2.0`）但功能需要 2.1+：提供降级路径（`SUPPORTED` 低版本能力）或把 `minVersion` 提升并明确告知用户；不要静默调用高版本 API（会不可用）。
4. 若需运行时判断，只在 `minVersion >= 2.1` 或已确认设备支持时使用 `getSystemInfo().minAPI`；按数值分段比较，不用字符串比较。
5. 对 Workout Extension / 自定义键盘 / Workout 数据等新特性，还要核对**设备能力**：设备表 `Latest API_LEVEL` 是否 ≥ 所需值，以及官方概览列出的设备范围（如 Workout Extension 文档列出的机型）。设备表值低于所需 API_LEVEL 的，直接标 `UNSUPPORTED`（当前最新固件也不满足）；表值满足但用户固件未升级的，标 `PARTIAL`/需确认实际固件。
6. 输出结论时必须带状态标记、运行环境、API_LEVEL、官方相对路径依据；不确定就标 `UNVERIFIED`。
