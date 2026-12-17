# 设备与兼容性（device-compatibility）

> 官方依据：`references/official-docs/zeppos-docs/docs/reference/related-resources/device-list.mdx`、`docs/guides/framework/device/compatibility.md`、`docs/guides/framework/device/screen-adaption.md`、`docs/guides/version-info/new-features-{30,35,40,42,50}.md`、`docs/guides/workout-extension/intro.mdx`、`docs/guides/keyboard/intro.mdx`、`docs/reference/app-json.mdx`。
>
> 设备逐项原始数据与完整表见 [`device-list.md`](./device-list.md) / [`device-list.json`](./device-list.json)。**注意：下文的“≥ 某 API_LEVEL 设备数”是按设备表 `Latest API_LEVEL` 计算的统计，仅代表官方表列出的最新值；真机实际兼容性取决于用户固件的 API_LEVEL，且这些设备还必须实际支持对应功能（如 Workout Extension）。**

## 1. 兼容性判断原则

1. **按 API_LEVEL 判断**：设备/固件实际 API_LEVEL ≥ API 文档标注的 API_LEVEL 才可用（`compatibility.md`）；不使用 Zepp OS 版本号、设备发布日期、营销版本号推断。
2. **API_LEVEL 比较规则**：从左到右按主/次版本数值比较，如 `3.1 > 3.0 > 2.98 > 2.1 > 2.0`（`compatibility.md:20-24`）。
3. **区分“设备表最新值”与“用户固件实际值”**：
   - 设备表 `Latest API_LEVEL` 是官方表列出的最新值（`device-list.mdx:10` 表头）。
   - 真机实际 API_LEVEL 需在 Zepp App → Device information 查询（`compatibility.md:46-52`、`tools/zepp-app.mdx#query-the-device-api-level`），或固件 ≥ 2.1 时用 `@zos/settings` `getSystemInfo().minAPI`（`settings/getSystemInfo.mdx`，API_LEVEL 2.1）。
   - 设备表最新值 < 所需 API_LEVEL：可直接判定该设备（按官方表最新固件）`UNSUPPORTED`；最新值 ≥ 所需值但实际固件未知：标 `PARTIAL`，需用户核对固件。
4. **1.0 设备不适用 2.0+ API**：Zepp OS 1.0 不支持 API_LEVEL，2.0 JS API 小程序无法运行于 1.0 设备（`compatibility.md:54-56,70-72`）。设备表有 5 款 1.0 设备，状态 `UNSUPPORTED`（对于 2.0+ API）。
5. **字段/参数级版本**：API 整体与内部字段可能不同 API_LEVEL（如 `openSync` 2.0，`options.appId` 3.0；`getDeviceInfo` 2.0，`uuid` 4.2 新增）；逐项核对 API 页。
6. **设备能力不等于 API_LEVEL**：即使 API_LEVEL 达到，功能还受设备形态/官方支持列表限制（Workout Extension、自定义键盘、SecondaryWidget 等）。

## 2. 设备清单概览（34 款 Zepp OS 设备 + 7 款 Non-Zepp OS）

以下均由 `device-list.mdx`（第 12–45、55–61 行）解析统计；逐款见 `device-list.md`。

| 维度 | 统计/分布 | 官方依据 |
| --- | --- | --- |
| Latest API_LEVEL | 4.4：3 款（Balance 3、Balance Ultra、Bip Max）；4.3：2 款（Cheetah 2 Ultra、Cheetah 2 Pro）；4.2：9 款；4.0：1 款（T-Rex 3）；3.7：1 款（Balance）；3.6：8 款；3.5：1 款（Active Edge）；3.0：1 款（Bip 5 Unity）；2.1：2 款（Bip 5、T-Rex 2）；2.0：1 款（GTR Mini）；无 API_LEVEL（Zepp OS 1.0）：5 款（GTS 4 mini、Band 7、GTR 3 Pro、GTR 3、GTS 3） | `device-list.mdx:12-45` |
| 屏幕形状 | round 23 款；square 10 款；band 1 款（Band 7） | 同上 |
| 分辨率种类 | 480×480（11）、390×450（6）、466×466（5）、454×454（4）、320×380（2）、416×416（2）、432×514（1，Bip Max）、360×360（1）、336×384（1）、194×368（1，Band 7） | 同上 |
| 物理按键数 | 1 键 7 款；2 键 12 款；3 键 1 款；4 键 11 款；5 键 2 款；`-` 1 款；数量因机型而异，不可假设统一按键 | 同上 |
| SecondaryWidget 支持 | YES 11 款；NO 19 款；`-` 4 款（1.0 设备） | `device-list.mdx` 第 10 列 |
| Non-Zepp OS 设备 | 7 款（GTR 2、GTR 2e、Zepp E Round/Square、T-Rex Pro、Amazfit Pop、GTS 2 mini）；不属于本 Skill 的 Zepp OS 2.0+ API 目标 | `device-list.mdx:51-61` |

### 2.1 关键 API_LEVEL 阈值与设备表最新值对照

> 由 `device-list.json` 自动计算。仅用于初筛；最终以用户固件实际 API_LEVEL + 官方 API 页为准。1.0 设备不计入“≥ 阈值”，单独列在最后一列。

| 所需 API_LEVEL（示例能力） | 设备表最新值 ≥ 阈值的设备数 | 设备表最新值 < 阈值（非 1.0） | 1.0 设备（无 API_LEVEL） |
| --- | --- | --- | --- |
| `2.0`（2.0 基线 API、FS 等） | 29 | 无 | 5 款：GTS 4 mini、Band 7、GTR 3 Pro、GTR 3、GTS 3 |
| `2.1`（Barometer、Geolocation、getSystemInfo 等） | 28 | GTR Mini（2.0） | 同上 5 款 |
| `3.0`（Canvas、App Service、Notification、Alarm、Media 等） | 26 | Bip 5（2.1）、GTR Mini（2.0）、T-Rex 2（2.1） | 同上 5 款 |
| `3.6`（Workout Extension 相关 `SPORT_DATA`/`getSportData` 等） | 24 | Bip 5 Unity（3.0）、Active Edge（3.5）、Bip 5（2.1）、GTR Mini（2.0）、T-Rex 2（2.1） | 同上 5 款 |
| `4.0`（Flex 布局 API、getter/setter、`@zos/timer` 等） | 15 | Active Edge（3.5）、Active（3.6）、Balance（3.7）、Cheetah Square/Pro/Round（3.6）、T-Rex Ultra（3.6）、GTR 4（3.6）、GTS 4（3.6）、Falcon（3.6）、Bip 5 Unity（3.0）、Bip 5（2.1）、GTR Mini（2.0）、T-Rex 2（2.1） | 同上 5 款 |
| `4.2`（自定义键盘 `keyboard` API 等） | 14：Balance 3、Balance Ultra、Bip Max、Cheetah 2 Ultra、Cheetah 2 Pro、Active 3 Premium、T-Rex Ultra 2、Active Max、T-Rex 3 Pro (44mm)、T-Rex 3 Pro (48mm)、Active 2 (Square)、Balance 2、Bip 6、Active 2 (Round) | 15：T-Rex 3（4.0）、Balance（3.7）、Active/Cheetah Square/Cheetah Pro/Cheetah Round/T-Rex Ultra/GTR 4/GTS 4/Falcon（3.6）、Active Edge（3.5）、Bip 5 Unity（3.0）、Bip 5/T-Rex 2（2.1）、GTR Mini（2.0） | 同上 5 款 |
| `4.3` / `4.4` | 4.3：2 款；4.4：3 款 | — | 同上 5 款 |
| `5.0`（`LIST_VIEW`、CBOR、`getRandomValues`、`getDataDiskInfo` 等） | **0 款**（截至本仓库 HEAD，设备表最高 Latest API_LEVEL 为 `4.4`） | 29 款非 1.0 设备全部低于 5.0（按设备表最新值） | 同上 5 款 |

**重要结论**：官方文档已发布 API_LEVEL `5.0` 新特性（`new-features-50.md`），但 `device-list.mdx` 当前没有任何设备的 `Latest API_LEVEL` 为 `5.0`（最高 `4.4`）。因此不能声称某款现有设备支持 5.0 API；状态 `UNVERIFIED`（需等待设备表更新或用户固件确认），代码若要使用 5.0 API，应设置 `minVersion: "5.0"` 并明确可能没有当前设备可运行。

## 3. 功能/形态兼容性矩阵

| 功能/能力 | 所需 API_LEVEL | 设备/形态条件 | 状态 | 官方依据 |
| --- | --- | --- | --- | --- |
| Zepp OS 2.0 新 JS API（`@zos/*` 基线） | 2.0 | 非 1.0 设备（设备表最新值 ≥ 2.0 的 29 款；1.0 的 5 款不支持） | `SUPPORTED`（满足 API_LEVEL 的非 1.0 设备；实际固件需确认） | `compatibility.md:54-56,70-74`、`device-list.mdx` |
| Canvas Widget | 3.0 | 设备表最新值 ≥ 3.0 的 26 款；Bip 5 / GTR Mini / T-Rex 2 / 5 款 1.0 设备不支持 | `SUPPORTED`（API_LEVEL ≥ 3.0 设备）；`UNSUPPORTED`（低于 3.0 或 1.0） | `CANVAS.mdx:6`、`device-list.mdx`、`canvas.md` |
| App Service（单次/持续） | 3.0 | 同上 ≥ 3.0 的 26 款；持续运行需 `device:os.bg_service` 权限 + 用户授权 | `PARTIAL`（仅 API_LEVEL ≥ 3.0 且授权；限用表见 `runtime.md`） | `app-service.md:149-165`、`global/AppService.mdx` |
| System Notification / Alarm | 3.0 | 设备表最新值 ≥ 3.0；需要对应权限 | `SUPPORTED`（API_LEVEL ≥ 3.0 + 权限） | `notification/*.mdx`、`alarm/*.mdx` |
| Workout Extension（`data-widget`） | 示例 `minVersion` 3.6；API 页 `SPORT_DATA`/`getSportData`/`DataWidget` 为 3.6；介绍文档称 Zepp OS 3.5 引入 | 官方介绍列出的可体验机型：Amazfit T-Rex 3、Amazfit Cheetah Pro、Amazfit Cheetah (Round)、Amazfit Cheetah Square、Amazfit T-Rex Ultra、Amazfit Falcon；UI 限制见 `javascript-support.md` §1.4 | `PARTIAL`（特定机型 + 受限 UI + 版本文档冲突按 3.6 校验） | `workout-extension/intro.mdx`、`workout-extension/quick-start.mdx:133-145`、`new-features-35.md`、`official-samples/workout-extensions/3.5/*/app.json` |
| 自定义键盘（`keyboard` API / `device:os.input.method`） | 4.2 | 设备表最新值 ≥ 4.2 的 14 款；`guides/keyboard/intro.mdx` 说明系统键盘使用场景与地区/机型支持差异，自定义键盘示例为 4.2 | `PARTIAL`（API_LEVEL ≥ 4.2 + 系统键盘场景/机型支持需核对；权限以官方示例为准） | `new-features-42.md`、`guides/keyboard/intro.mdx`、`ui/keyboard.mdx`、`application/4.2/*/app.json` |
| Flex 布局与 Widget getter/setter | 4.0 | 设备表最新值 ≥ 4.0 的 15 款 | `SUPPORTED`（API_LEVEL ≥ 4.0）；低于 4.0 `UNSUPPORTED` | `new-features-40.md`、`ui/gettersetter.mdx`、`ui/updateLayout.mdx` |
| `@zos/timer` `createSysTimer`（App Service 系统定时器） | 4.0 | 设备表最新值 ≥ 4.0 的 15 款，且代码运行在 App Service | `SUPPORTED`（API_LEVEL ≥ 4.0） | `timer/createSysTimer.mdx`、`app-service.md:130` |
| API_LEVEL 5.0 新特性 | 5.0 | 设备表尚无 Latest API_LEVEL ≥ 5.0 的设备 | `UNVERIFIED`（当前设备表 0 款满足；需固件/设备表更新） | `new-features-50.md`、`device-list.mdx` |
| SecondaryWidget | 2.0（Widget 生命周期等） | 仅设备表 `SecondaryWidget support = YES` 的 11 款：Active 2 (Square)、Balance 2、Bip 6、Active 2 (Round)、Bip 5 Unity、Active、Balance、Bip 5、GTR Mini、GTR 4、GTS 4；NO 的 19 款不支持；`-` 4 款为 1.0 | `PARTIAL`（仅表列 YES 设备）；`UNSUPPORTED`（表列 NO） | `device-list.mdx` 第 10 列、`life-cycle.md:28-30`、`framework/device/secondary-widget.md` |
| Watchface 表盘 | 表盘项目，API_LEVEL 取决于用到的 API/项目配置 | 官方表列 `Watchface preview image resolution` 每款不同（如 480×480 → 324×324；390×450 → 266×307；432×514 → 294×350；Band 7 194×368 → 152×288） | `PARTIAL`（按表盘预览分辨率与项目 API_LEVEL） | `device-list.mdx`、`reference/app-json.mdx`、`watchface/` |
| 屏幕形状/分辨率适配 | API_LEVEL 3.0 的 v3 屏幕适配方案 | 所有设备；按 `st`（r/s/b）、`sr`（w+宽度）与 `designWidth` 适配；Bip Max 特例 | `SUPPORTED`（v3 `app.json` 规范）；见 §4 | `screen-adaption.md:6-14,33-99`、`app-json.mdx` |
| 物理按键 | — | 1–5 键因机型不同（见 §2）；没有统一按键数 | `UNVERIFIED`（具体按键映射按 `interaction` 文档与设备，不假设） | `device-list.mdx`、`interaction/*.mdx` |

## 4. 屏幕形状、分辨率与适配（官方 v3 规范）

依据：`docs/guides/framework/device/screen-adaption.md`、`docs/reference/device-app-api/newAPI/utils/px.mdx`、`docs/reference/app-json.mdx:283-330`。

### 4.1 设计基准与屏幕类型

- 规范只适用于 `app.json` **v3 及以上**（`screen-adaption.md:12-14`）。状态：`SUPPORTED`（API_LEVEL 3.0+ 的新屏幕适配方案）。
- 屏幕类型 `st`：`r` 圆形、`s` 方形、`b` 手环（`screen-adaption.md:61-67`）。
- 分辨率标识 `sr`：`w<width>`，如 `w320`、`w432`（`screen-adaption.md:69-71`）。
- 官方设计基准：圆屏 **480×480 px**；方屏 **390×450 px**；手环 **194×368 px**（`screen-adaption.md:16-22`）。
- `designWidth`：设计稿基准宽度；未配置时默认圆屏 480、方屏 390、手环 194（`screen-adaption.md:97-99`）。图片资源在构建时会按 `designWidth` 自动缩放（示例：480 基准下 50×50 图在 416 宽圆屏缩为 `ceil(50×416/480)=43` px，保持宽高比，`screen-adaption.md:93-95`）。

### 4.2 `app.json` `platforms` 与资源/布局文件

```json
{
  "platforms": [
    { "st": "r" },
    { "st": "s" },
    { "st": "b" },
    { "st": "s", "sr": "w320" }
  ]
}
```

- 每种屏幕特征对应独立资源目录 `assets/<target>.<config-qualifier>/`（`screen-adaption.md:73-91`），且 `<target>` 必须与 `targets` 键名一致（`app-json.mdx:127-129`）。
- 布局文件命名：`[name].[config-qualifier].layout.js`；`config-qualifier` 规则：`sr` 值在前，`st` 值在后，两者都有时用 `-` 连接（例：`{st:"s", sr:"w320"}` → `w320-s` → 文件 `index.w320-s.layout.js`）（`screen-adaption.md:137-161`）。
- 在页面 JS 用 `zosLoader:` 前缀让构建自动选对应布局：`import { layout } from 'zosLoader:./[name].[pf].layout.js'`（`screen-adaption.md:163-172`）。

### 4.3 `px()` 使用规则

- 对 Widget 的坐标、宽高、字体大小等设计稿基准值使用 `@zos/utils` 的 `px()` 包裹（`screen-adaption.md:101-131`；`utils/px.mdx`，API_LEVEL `2.0`）。
- **不要**对 `getDeviceInfo()` 返回的实际 `width`/`height` 再用 `px()`（否则会二次缩放）；混用设计基准与实际尺寸时可写成 `w: width + px(20)`（`screen-adaption.md:133-135`）。
- 状态：`SUPPORTED`（Device App，`px()` API_LEVEL 2.0；v3 适配方案 API_LEVEL 3.0）。

### 4.4 Amazfit Bip Max 特例（`screen-adaption.md:182-205`）

- 设备表：Bip Max `Latest API_LEVEL 4.4`、square、圆角半径 106、分辨率 432×514、2 物理键、SecondaryWidget NO（`device-list.md` 第 3 行）。但若不单独适配，`getDeviceInfo()` 返回 `390×450`，绘制区也是 `390×450`，在屏幕上水平垂直居中（`screen-adaption.md:186`）。
- 单独适配做法（全部来自 `screen-adaption.md:188-205`）：
  1. `app.json` 的 `app` 下设置 `"_pikeCompatibled": 1`。
  2. `platforms` 中加入 `{ "st": "s", "sr": "w432", "dw": 432 }`。
  3. 在每个 `*.s.layout.js` 同目录创建 `*.w432-s.layout.js`，内容与对应 `*.s.layout.js` 相同。
  4. `assets` 下以 `s` 为基准增加 `w450-s` 资源目录；资源内容可与 `s` 共享。
  5. 按设计稿调整 `x`/`y`，按需调整图片 `w`/`h`。
- 应用后 `getDeviceInfo()` 返回实际值 `432×514`（`screen-adaption.md:205`）。状态：`PARTIAL`（需要该特殊适配才拿到实际分辨率；否则按 390×450 居中）。

### 4.5 屏幕/分辨率编码规则（生成代码必须遵守）

1. 不硬编码某款设备分辨率；使用 `app.json` v3 `platforms` + `designWidth` + `px()` + `layout.[pf].layout.js`。
2. 圆屏注意内容不要贴边/超出可视区域；是否裁剪、安全区等官方文档若未量化则不要编造像素安全区，标 `UNVERIFIED` 并用官方设计规范/模拟器确认。状态：`PARTIAL`（形状适配规范有基准，但安全区像素未在本文件引用文档中给出）。
3. 资源放 `assets/<target>.<qualifier>/`；使用 `raw` 目录时注意编译后拷到 `/assets`（见 `runtime.md` §5）。
4. 不同屏幕形状可能对应不同页面布局；不要在代码中自己用 `getDeviceInfo().width` 判断形状来替代官方布局文件机制（可在必要时用官方 `getDeviceInfo` 字段，字段以 `device/getDeviceInfo.mdx` 为准）。
5. Bip Max 如作为目标设备，必须按 §4.4 特例处理并测试。

## 5. 设备适配核对流程（示例：目标设备为 Amazfit Cheetah Pro）

1. 查 `device-list.md`：Cheetah Pro → Latest API_LEVEL `3.6`、Zepp OS `3.5`、round、480×480、物理键 2、SecondaryWidget NO、deviceSource `8126720*`（中国大陆版）、`8126721`。
2. 确认用户固件实际 API_LEVEL：若为 `3.6`（表最新值），则可用 API 最高到 3.6；若低于 `3.6`，降级或提示升级。**不要看 Zepp OS 3.5 推断 API 能力**。
3. 要给 Cheetah Pro 做「运动扩展」：API 页 `SPORT_DATA`/`getSportData` 为 `3.6`，设备表最新值 `3.6`，且该机型在 `workout-extension/intro.mdx` 列出的可体验机型中 → `SUPPORTED`（API_LEVEL ≥ 3.6 + 该机型支持）；但 Workout Extension 的 UI 限制（不可滑动/不可手势/不可按键等）仍需遵守，且示例 `minVersion` 要写 `3.6`。
4. 要给 Cheetah Pro 用 API_LEVEL `4.0` 的 Flex 布局 / getter-setter：设备表最新值 `3.6 < 4.0` → `UNSUPPORTED`（按官方表最新固件也不满足）。
5. 圆屏 480×480：`platforms` 至少包含 `{ "st": "r" }`，`designWidth: 480`，`px()` 缩放，布局文件 `*.r.layout.js`。

> 其它任何设备按同一流程：`device-list.md` → 实际 API_LEVEL → `lookup-index.md` 查 API 页与权限 → 屏幕/形态/运行环境核对 → 输出带状态与依据的结论。

## 6. 面向输出的兼容性判定表（模板）

在回答用户或写代码注释时，可按以下表填写，每行必须有状态与依据：

| 需求/API | 目标设备/环境 | 要求 API_LEVEL | 设备表最新 API_LEVEL | 实际/假设固件 API_LEVEL | 状态 | 依据（官方相对路径） |
| --- | --- | --- | --- | --- | --- | --- |
| 例：Canvas 绘图 | Cheetah Pro / Device App | 3.0 | 3.6 | 假设 3.6（需真机确认） | `SUPPORTED`（按表最新值） | `ui/widget/CANVAS.mdx:6`、`device-list.mdx` |
| 例：自定义键盘 `keyboard` API | 某 3.6 设备 | 4.2 | 3.6 | — | `UNSUPPORTED`（表最新值不足） | `ui/keyboard.mdx`、`device-list.mdx` |
| 例：App Service 内 `setTimeout` | 任意 / App Service | 2.0（但限用表 NO） | — | — | `UNSUPPORTED`（App Service） | `framework/device/app-service.md:130` |
