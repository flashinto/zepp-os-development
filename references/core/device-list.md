# 设备清单（device-list）

> 本文件由官方 `device-list.mdx` 解析生成，数据原件见 [`device-list.json`](./device-list.json)。官方原文：`references/official-docs/zeppos-docs/docs/reference/related-resources/device-list.mdx`（第 12–45 行为 Zepp OS 设备，第 55–61 行为 Non-Zepp OS 设备）。线上地址：<https://github.com/zepp-health/zeppos-docs/blob/main/docs/reference/related-resources/device-list.mdx>。

## 使用规则

- 兼容性判断以每台设备固件实际的 **`API_LEVEL`** 为准；本表的 `Latest API_LEVEL` 只是官方表列出的最新值，不代表每台已售设备当前固件值。用户真机值需在 Zepp App → Device information 查询（见 `docs/guides/framework/device/compatibility.md` 与 `docs/guides/tools/zepp-app.mdx`）。
- 不要用 `Latest Zepp OS Version` 或设备发布时间推断 API 能力。
- `-` 出现在 `Latest API_LEVEL` 列表示该设备为 Zepp OS 1.0，**不支持 API_LEVEL 概念**（`docs/guides/framework/device/compatibility.md` 第 54–56、70–72 行）。
- `deviceSource` 带 `*` 表示中国大陆版（`device-list.mdx` 第 47–49 行）。
- 屏幕形状/半径/分辨率/物理按键/表盘预览分辨率/SecondaryWidget 支持均按官方表逐列转录，未做推断。

## Zepp OS 设备（34 款）

| # | 设备名称 | Latest API_LEVEL | Latest Zepp OS Version | deviceSource（`*`=中国大陆版） | 屏幕形状 | 圆角半径 | 分辨率 | 物理按键数 | 表盘预览分辨率 | SecondaryWidget |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Amazfit Balance 3 | 4.4 | 5.0 | 11141376*, 11141377, 11141379 | round | - | 480 x 480 | 5 | 324 x 324 | NO |
| 2 | Amazfit Balance Ultra | 4.4 | 5.0 | 11075840*, 11075841 | round | - | 480 x 480 | 5 | 324 x 324 | NO |
| 3 | Amazfit Bip Max | 4.4 | 5.0 | 11206915 | square | 106 | 432 x 514 | 2 | 294 x 350 | NO |
| 4 | Amazfit Cheetah 2 Ultra | 4.3 | 5.0 | 9961728*, 9961729 | round | - | 480 x 480 | 4 | 324 x 324 | NO |
| 5 | Cheetah 2 Pro | 4.3 | 5.0 | 11010304*, 11010305, 11010307 | round | - | 466 x 466 | 4 | 314 x 314 | NO |
| 6 | Active 3 Premium | 4.2 | 5.0 | 10944768*, 10944769, 10944771, 10948867 | round | - | 466 x 466 | 4 | 314 x 314 | NO |
| 7 | Amazfit T-Rex Ultra 2 | 4.2 | 5.0 | 10879232*, 10879233, 10879235 | round | - | 480 x 480 | 4 | 324 x 324 | NO |
| 8 | Amazfit Active Max | 4.2 | 5.0 | 10813697, 10813699 | round | - | 480 x 480 | 2 | 324 x 324 | NO |
| 9 | Amazfit T-Rex 3 Pro (44mm) | 4.2 | 5.0 | 10682624*, 10682625, 10682627 | round | - | 466 x 466 | 4 | 314 x 314 | NO |
| 10 | Amazfit T-Rex 3 Pro (48mm) | 4.2 | 5.0 | 10551552*, 10551553, 10551555 | round | - | 480 x 480 | 4 | 324 x 324 | NO |
| 11 | Amazfit Active 2 (Square) | 4.2 | 5.0 | 10223872*, 10223873, 10223875 | square | 86 | 390 x 450 | 2 | 266 x 307 | YES |
| 12 | Amazfit Balance 2 | 4.2 | 5.0 | 9568512*, 9568513, 9568515 | round | - | 480 x 480 | 2 | 324 x 324 | YES |
| 13 | Amazfit Bip 6 | 4.2 | 5.0 | 9765120*, 9765121, 10158337 | square | 86 | 390 x 450 | 2 | 266 x 307 | YES |
| 14 | Active 2 (Round) | 4.2 | 5.0 | 8913152*, 8913153, 8913155, 8913159, 10092800*, 10092801, 10092803, 10092807 | round | - | 466 x 466 | 2 | 314 x 314 | YES |
| 15 | Amazfit T-Rex 3 | 4.0 | 4.5 | 8716544*, 8716545, 8716547 | round | - | 480 x 480 | 4 | 324 x 324 | NO |
| 16 | Amazfit Bip 5 Unity | 3.0 | 3.0 | 8782081, 8782088, 8782089 | square | 69 | 320 x 380 | 1 | 200 x 238 | YES |
| 17 | Amazfit Active Edge | 3.5 | 3.5 | 8388864*, 8388865 | round | - | 360 x 360 | 4 | 243 x 243 | NO |
| 18 | Amazfit Active | 3.6 | 4.0 | 8323328*, 8323329 | square | 86 | 390 x 450 | 1 | 266 x 307 | YES |
| 19 | Amazfit Balance | 3.7 | 4.0 | 8519936*, 8519937, 8519939 | round | - | 480 x 480 | 2 | 324 x 324 | YES |
| 20 | Amazfit Cheetah (Square) | 3.6 | 3.5 | 8257793 | square | 86 | 390 x 450 | 3 | 266 x 307 | NO |
| 21 | Amazfit Bip 5 | 2.1 | 2.1 | 8454400*, 8454401 | square | 69 | 320 x 380 | 1 | 200 x 238 | YES |
| 22 | Amazfit Cheetah Pro | 3.6 | 3.5 | 8126720*, 8126721 | round | - | 480 x 480 | 2 | 324 x 324 | NO |
| 23 | Amazfit Cheetah (Round) | 3.6 | 3.5 | 8192256*, 8192257 | round | - | 454 x 454 | 2 | 306 x 306 | NO |
| 24 | Amazfit T-Rex Ultra | 3.6 | 3.5 | 6553856*, 6553857 | round | - | 454 x 454 | 4 | 306 x 306 | NO |
| 25 | Amazfit GTR Mini | 2.0 | 2.0 | 250, 251 | round | - | 416 x 416 | 1 | 280 x 280 | YES |
| 26 | Amazfit GTR 4 | 3.6 | 3.5 | 7930112*, 7930113, 7864577 | round | - | 466 x 466 | 2 | 314 x 314 | YES |
| 27 | Amazfit GTS 4 | 3.6 | 3.5 | 7995648*, 7995649 | square | 86 | 390 x 450 | 1 | 266 x 307 | YES |
| 28 | Amazfit GTS 4 mini | - | 1.0 | 246*, 247 | square | 80 | 336 x 384 | 1 | 228 x 260 | NO |
| 29 | Amazfit Falcon | 3.6 | 3.5 | 414*, 415 | round | - | 416 x 416 | 4 | 280 x 280 | NO |
| 30 | Amazfit Band 7 | - | 1.0 | 252, 253, 254 | band | 25 | 194 x 368 | - | 152 x 288 | - |
| 31 | Amazfit GTR 3 Pro | - | 1.0 | 229*, 230, 242*, 6095106* | round | - | 480 x 480 | 2 | 324 x 324 | - |
| 32 | Amazfit GTR 3 | - | 1.0 | 226*, 227 | round | - | 454 x 454 | 2 | 306 x 306 | - |
| 33 | Amazfit GTS 3 | - | 1.0 | 224*, 225 | square | 86 | 390 x 450 | 1 | 266 x 307 | - |
| 34 | Amazfit T-Rex 2 | 2.1 | 2.1 | 418*, 419 | round | - | 454 x 454 | 4 | 306 x 306 | NO |

### 分布统计（由本表计算）

- Latest API_LEVEL 分布：`2.0` 1 款；`2.1` 2 款；`3.0` 1 款；`3.5` 1 款；`3.6` 8 款；`3.7` 1 款；`4.0` 1 款；`4.2` 9 款；`4.3` 2 款；`4.4` 3 款；`Zepp OS 1.0（无 API_LEVEL）` 5 款
- 屏幕形状分布：round 23 款；square 10 款；band 1 款
- SecondaryWidget：YES 11 款；NO 19 款；`-` 4 款

## Non-Zepp OS 设备（7 款，仅转录，不适用于本 Skill 的 Zepp OS 2.0+ JS API）

| # | 设备名称 | deviceSource | 屏幕形状 | 圆角半径 | 分辨率 | 物理按键数 | 表盘预览分辨率 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Amazfit GTR 2 | 63, 64, 244 | round | - | 454 x 454 | 2 | 306 x 306 |
| 2 | Amazfit GTR 2e | 206, 209 | round | - | 454 x 454 | 2 | 306 x 306 |
| 3 | Zepp E (Round) | 57, 81 | round | - | 416 x 416 | 1 | 280 x 280 |
| 4 | Zepp E (Square) | 61, 82 | square | 60 | 348 x 442 | 1 | 254 x 323 |
| 5 | Amazfit T-Rex Pro | 83, 200 | round | - | 360 x 360 | 4 | 220 x 220 |
| 6 | Amazfit Pop | 68 | square | 43 | 302 x 320 | 1 | 202 x 214 |
| 7 | Amazfit GTS 2 mini | 91, 92 | square | 64 | 306 x 354 | 1 | 210 x 242 |

## 数据边界

- 官方表列的是 `Latest API_LEVEL`。实际开发必须按目标固件的 `API_LEVEL` 与 `minVersion` 判断；运行时查询固件 API_LEVEL 可用 `@zos/settings` 的 `getSystemInfo()`（API_LEVEL `2.1`）返回的 `minAPI` 字段（见 `docs/reference/device-app-api/newAPI/settings/getSystemInfo.mdx`）。
- 表中未列出某设备/能力时不要推断；标记 `UNVERIFIED` 并查官方文档或真机/模拟器确认。
- 本项目未修改官方原始文件；重新同步后可用 `scripts/check-docs-status.sh` 检查设备表行数是否仍为 34 + 7。

