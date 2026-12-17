# Canvas（Device App UI Widget）

> 权威依据：`references/official-docs/zeppos-docs/docs/reference/device-app-api/newAPI/ui/widget/CANVAS.mdx`（下称 `CANVAS.mdx`，当前官方文档唯一主 API）、`docs/reference/device-app-api/newAPI/ui/addEventListener.mdx`、`docs/reference/device-app-api/newAPI/ui/createWidget.mdx`、`docs/guides/version-info/new-features-30.md`。
>
> **它不是 Web Canvas**：官方未提供 `<canvas>`、`getContext('2d')`、`CanvasRenderingContext2D` 或 `Image` 对象；不要照抄浏览器 Canvas 教程。状态：`UNSUPPORTED`（Web Canvas API 在 Zepp OS Device App 中无官方支持）。

## 1. 基本事实

| 项目 | 官方内容 | 状态 | 依据 |
| --- | --- | --- | --- |
| 引入版本 | `Start from API_LEVEL 3.0` | `SUPPORTED`（Device App，API_LEVEL ≥ 3.0） | `CANVAS.mdx:6`、`new-features-30.md` |
| 导入/创建 | `import { createWidget, widget } from '@zos/ui'`；`const canvas = createWidget(widget.CANVAS, Param)` | `SUPPORTED` | `CANVAS.mdx:22-28` |
| 参数 `x`/`y`/`w`/`h` | 均为 `number`，全部 **Required YES**，单位坐标/像素 | `SUPPORTED` | `CANVAS.mdx:30-46` |
| 权限 | `CANVAS.mdx` 未标 `permission code:`，不需要额外权限（以页面为准） | `SUPPORTED`（无需额外权限标注） | `CANVAS.mdx` 全文无 permission 标注 |
| 能力范围 | 基础绘制（点/线/矩形/矩形填充/椭圆/扇形/多边形）；图片；文本；Paint；垂直堆叠**最多 3 层**；清理画布；`addEventListener` 交互事件 | `SUPPORTED`（Device App，3.0+） | `CANVAS.mdx:12-20` |
| 运行环境 | Device App UI Widget | `SUPPORTED`（Device App）；App Service `UNSUPPORTED`（`@zos/ui` 全模块在 App Service 限用表为 NO） | `app-service.md:131`、`runtime.md` §3.2 |
| 事件 | `canvas.addEventListener(event.CLICK_UP, cb)`；`info` 含 `x`、`y`（示例 `console.log(info.x)`/`info.y`）；完整事件列表见 `addEventListener.mdx` 与 `event` 常量 | `SUPPORTED`（Device App；具体事件按 `addEventListener.mdx`） | `CANVAS.mdx:387-398` |

创建示例（来自 `CANVAS.mdx:39-46`）：

```js
const canvas = createWidget(widget.CANVAS, {
  x: 0,
  y: 0,
  w: 100,
  h: 100
})
```

## 2. 方法完整索引（全部来自 `CANVAS.mdx`）

### 2.1 `setPaint(Param: object): void`（`CANVAS.mdx:48-68`）

| 属性 | 说明 | Required | 类型 |
| --- | --- | --- | --- |
| `color` | 颜色（十六进制数值，如 `0xff0000`） | YES | `number` |
| `line_width` | 线宽 | YES | `number` |

```js
canvas.setPaint({ color: 0xff0000, line_width: 10 })
```

`setPaint` 设置线宽/颜色，影响 `drawLine`、`strokeRect`、`strokeCircle`、`strokeEllipse`、`strokeArc`、`strokePoly` 等描边绘制（`CANVAS.mdx:96,124,158,190,264`）。

### 2.2 点、线

| 方法 | 参数（YES 必填；NO 可选） | 说明 | 依据 |
| --- | --- | --- | --- |
| `canvas.drawPixel({ x, y, color? })` | `x` YES `number`；`y` YES `number`；`color` NO `number` | 画单个像素点 | `CANVAS.mdx:70-92` |
| `canvas.drawLine({ x1, y1, x2, y2, color? })` | `x1`/`y1` 起点 YES `number`；`x2`/`y2` 终点 YES `number`；`color` NO `number` | 画线段；线宽和颜色由 `setPaint` 设置（可传 `color` 覆盖） | `CANVAS.mdx:94-120` |

### 2.3 矩形（`CANVAS.mdx:122-154`）

| 方法 | 参数 | 说明 |
| --- | --- | --- |
| `canvas.strokeRect({ x1, y1, x2, y2, color? })` | `x1`/`y1` 起点 YES `number`；`x2`/`y2` 终点 YES `number`；`color` NO `number` | 用 `setPaint` 的线宽/颜色画矩形描边路径 |
| `canvas.drawRect({ x1, y1, x2, y2, color? })` | 同上 | 画矩形填充 |

```js
canvas.drawRect({ x1: 60, y1: 20, x2: 120, y2: 60, color: 0xff00ff })
```

### 2.4 圆（`CANVAS.mdx:156-186`）

| 方法 | 参数 | 说明 |
| --- | --- | --- |
| `canvas.strokeCircle({ center_x, center_y, radius, color? })` | `center_x`/`center_y` 圆心 YES `number`；`radius` YES `number`；`color` NO `number` | 用 `setPaint` 画圆描边 |
| `canvas.drawCircle({ center_x, center_y, radius, color? })` | 同上 | 画圆填充 |

### 2.5 椭圆（`CANVAS.mdx:188-220`）

| 方法 | 参数 | 说明 |
| --- | --- | --- |
| `canvas.strokeEllipse({ center_x, center_y, radius_x, radius_y, color? })` | `center_x`/`center_y` 椭圆中心 YES `number`；`radius_x`/`radius_y` x/y 方向半径 YES `number`；`color` NO `number` | 用 `setPaint` 画椭圆描边 |
| `canvas.drawEllipse({ center_x, center_y, radius_x, radius_y, color? })` | 同上 | 画椭圆填充 |

### 2.6 弧/扇形（`CANVAS.mdx:222-260`）

| 方法 | 参数 | 说明 |
| --- | --- | --- |
| `canvas.strokeArc({ center_x, center_y, radius_x, radius_y, start_angle, end_angle, color? })` | 中心/半径 YES `number`；`start_angle`、`end_angle` YES `number`；`color` NO `number` | 画扇形描边路径 |
| `canvas.drawArc({ center_x, center_y, radius_x, radius_y, start_angle, end_angle, color? })` | 同上 | 画扇形填充 |

- **角度约定**：`0 degrees in the 3 o'clock direction`（3 点钟方向为 0°），文档示例使用负角度如 `start_angle: -150, end_angle: -30`（`CANVAS.mdx:246-259`）。`end_angle` 在表中描述原文误写为 "Start angle"，实际为结束角（官方表格笔误，参数名与示例明确）。
- 官方注释：相比 `drawEllipse`，增加 `start_angle`/`end_angle`，从椭圆中心截取一部分作为扇形（`CANVAS.mdx:224`）。

### 2.7 多边形（`CANVAS.mdx:262-302`）

| 方法 | 参数 | 说明 |
| --- | --- | --- |
| `canvas.strokePoly({ data_array, color? })` | `data_array` YES，`Coordinate` 数组，长度至少 3；`color` NO `number` | 用 `setPaint` 画多边形描边 |
| `canvas.drawPoly({ data_array, color? })` | 同上 | 画多边形填充 |

`Coordinate`：`{ x: number, y: number }`。官方示例（`CANVAS.mdx:290-302`）中 `rotate` 不存在，坐标数组最后一个点可回到起点。

### 2.8 文本 `canvas.drawText({ x, y, text, text_size, color? })`（`CANVAS.mdx:304-329`）

| 属性 | 说明 | Required | 类型 |
| --- | --- | --- | --- |
| `x` | 文本 x 坐标 | YES | `number` |
| `y` | 文本 y 坐标 | YES | `number` |
| `text` | 文本内容 | YES | `string` |
| `text_size` | 文字大小 | YES | `number` |
| `color` | 颜色 | NO | `number` |

### 2.9 图片 `canvas.drawImage({ x, y, w, h, image, alpha? })`（`CANVAS.mdx:331-359`）

| 属性 | 说明 | Required | 类型 |
| --- | --- | --- | --- |
| `x` | 图片 x 坐标 | YES | `number` |
| `y` | 图片 y 坐标 | YES | `number` |
| `w` | 图片宽度 | YES | `number` |
| `h` | 图片高度 | YES | `number` |
| `image` | 图片路径（示例 `'images/canvas/background.png'`，相对 `/assets` 资源路径） | YES | `string` |
| `alpha` | 透明度 `[0-255]`，`0` 为全透明 | NO | `number` |

### 2.10 清理 `canvas.clear({ x, y, w, h })`（`CANVAS.mdx:361-385`）

| 属性 | 说明 | Required | 类型 |
| --- | --- | --- | --- |
| `x` | 矩形 x 坐标 | YES | `number` |
| `y` | 矩形 y 坐标 | YES | `number` |
| `w` | 矩形区域宽度 | YES | `number` |
| `h` | 矩形区域高度 | YES | `number` |

按矩形区域清理画布。

### 2.11 交互事件（`CANVAS.mdx:387-398`）

```js
import { event } from '@zos/ui'

canvas.addEventListener(event.CLICK_UP, function cb(info) {
  console.log(info.x)
  console.log(info.y)
})
```

- `addEventListener` 为 API_LEVEL `2.0`：`(eventId: EventId, callback: (event: Event) => void) => void`；`EventId` 官方值：`event.MOVE`（滑动）、`event.CLICK_DOWN`（按下）、`event.CLICK_UP`（抬起）、`event.MOVE_IN`（移入）、`event.MOVE_OUT`（移出）（`docs/reference/device-app-api/newAPI/ui/addEventListener.mdx`）。`event` 由 `@zos/ui` 具名导出（`import { createWidget, widget, event } from '@zos/ui'`）。
- Canvas 支持 `addEventListener` 监听用户交互事件属于官方能力列表（`CANVAS.mdx:20`），状态 `SUPPORTED`（Device App，3.0+）；事件回调 `Event` 字段只有部分在文档示例出现（`info.x` 等），其余字段需按 `addEventListener.mdx` 与实际事件核对，不要臆造。

## 3. 最小可用示例（严格按当前 `CANVAS.mdx` 命名）

```js
import { createWidget, widget, event } from '@zos/ui'
import { px } from '@zos/utils'

Page({
  build() {
    const canvas = createWidget(widget.CANVAS, {
      x: 0,
      y: 0,
      w: px(480),
      h: px(480)
    })

    canvas.setPaint({ color: 0xff0000, line_width: 4 })
    canvas.drawLine({ x1: px(80), y1: px(120), x2: px(400), y2: px(120), color: 0xffffff })
    canvas.drawRect({ x1: px(60), y1: px(160), x2: px(220), y2: px(260), color: 0x00ff00 })
    canvas.strokeCircle({ center_x: px(340), center_y: px(220), radius: px(50) })
    canvas.drawText({ x: px(120), y: px(300), text: 'Hello Zepp OS', text_size: px(32) })
    canvas.drawImage({ x: px(0), y: px(0), w: px(120), h: px(120), image: 'images/logo.png', alpha: 255 })
    canvas.clear({ x: px(0), y: px(0), w: px(40), h: px(40) })

    canvas.addEventListener(event.CLICK_UP, (info) => {
      console.log(info.x, info.y)
    })
  }
})
```

> 注意：上面的 `px()` 用法来自 `screen-adaption.md:101-135` 与 `utils/px.mdx`；如果页面布局由 `layout.js` 提供，则应把尺寸放在 `layout.js` 并按官方屏幕适配规范（`device-compatibility.md`）处理，不要同时混用两套坐标假设。`event.CLICK_UP` 的坐标 `info.x`/`info.y` 是全局屏幕坐标还是相对 Canvas 坐标，`CANVAS.mdx` 与 `addEventListener.mdx` 均未说明，需真机确认（标 `UNVERIFIED`，不要写死假设）。

## 4. 旧官方示例与当前文档的差异（必须注意）

官方示例 `official-samples/zeppos-samples/application/3.0/3.0-feature/pages/canvas.js` 与当前 `CANVAS.mdx` 存在命名/API 差异：

| 当前文档（`CANVAS.mdx`） | `3.0-feature/pages/canvas.js` 实际写法 | 处理 |
| --- | --- | --- |
| `import { createWidget, widget, event } from '@zos/ui'`；`createWidget(widget.CANVAS, param)` | `import hmUI from '@zos/ui'`；`hmUI.createWidget(hmUI.widget.CANVAS, {...})` | 旧默认导入/`hmUI.*` 写法在当前文档未作为推荐形式出现；以当前文档 ESM 具名导入为准，旧示例只能参考思路 |
| `drawRect({ x1, y1, x2, y2 })` / `strokeRect(...)` | `canvasIndex2.drawFill({...})`（文档无 `drawFill` 方法） | **`drawFill` 不在当前 `CANVAS.mdx` 中，不要照抄**；改用 `drawRect`/`strokeRect` 或经官方文档核对 |
| `drawText`、`drawImage`、`drawCircle`、`setPaint`、`drawLine` 等 | 示例使用 `drawImage`、`drawText`、`drawCircle` | 方法名一致的部分可按参数表使用；但整体仍建议以当前 `CANVAS.mdx` 为准 |
| `addEventListener(event.CLICK_UP, cb)` | 示例用 `canvasIndex0.addEventListener(hmUI.event.CLICK_UP, btnUpCb)`，还使用 `hmUI.event.CLICK_DOWN`、`hmUI.event.MOVE` | `CLICK_DOWN`/`MOVE` 在 `addEventListener.mdx` 的 `EventId` 表中有官方定义（`event.CLICK_DOWN`、`event.MOVE`）；但推荐按当前文档用 `import { event } from '@zos/ui'`，不照抄旧的 `hmUI.event` 默认导入写法 |
| `setInterval` 驱动动画（`canvas.js:238`） | 官方示例这样做 | 但 Device JS Support 写 Timers 不支持（见 `javascript-support.md` §2.2），Canvas 动画用定时器属于 `PARTIAL`/需验证；不要据此保证所有固件可用 |

结论：Canvas 以 `CANVAS.mdx`（API_LEVEL 3.0）为唯一主 API；`3.0-feature/pages/canvas.js` 是历史示例，索引里标为「旧写法，不可盲抄」。

## 5. Canvas 与其它能力的边界

- Canvas 不能替代整页 Widget 布局；页面仍由 `Page({ build })` + `createWidget` 构建，Canvas 是其中一个 Widget（`CANVAS.mdx:22-28`）。
- 屏幕适配：Canvas 本身坐标用传入的 `x/y/w/h`；`px()` 对 Canvas 参数与绘制坐标同样应遵循官方屏幕适配规则（`screen-adaption.md`）；Bip Max 等特殊分辨率按 `device-compatibility.md` 与 `screen-adaption.md:182-205` 处理。状态：`PARTIAL`（需按设备适配，不可硬编码 480×480）。
- 最多三层垂直堆叠（官方能力列表第 5 条，`CANVAS.mdx:18`）；超出三层的堆叠行为官方未说明，标 `UNVERIFIED`。
- 性能/帧率/重绘机制当前 `CANVAS.mdx` 未说明，标 `UNVERIFIED`；不要承诺 60fps 等指标。
