# DeepPCB 离线评测结果（split=dev，正式结果）

- 配置哈希：`37e154ddf662f07f`
- 划分来源：`official`
- 创建时间：`2026-12-21T10:31:28+08:00`
- 环境：Python `3.12.14`，OpenCV `4.14.0`，NumPy `2.3.5`，平台 `Windows-11-10.0.22000-SP0`
- 数据根目录（运行时）：`D:\harness\datasets\DeepPCB`
- 命令：`python.exe evaluate.py --deeppcb-root D:\harness\datasets\DeepPCB --config data\eval\reeval_20261221_101303\config.toml --split dev --calibration-sim --out data\eval\reeval_20261221_101303\dev_calsim.json`

## 主结果

| τ | 图像数 | Recall | Precision | F1 | 误报每图 | 方向归因准确率 | 中位耗时(ms) | p95(ms) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 1000 | 0.9277 | 0.9173 | 0.9225 | 0.5750 | 1.0000 | 66.5 | 74.4 |
| 0.33 | 1000 | 0.9463 | 0.9357 | 0.9410 | 0.4470 | 1.0000 | 66.5 | 74.4 |

> 方向归因准确率的计算口径：匹配候选中 `candidate.polarity == POLARITY_GROUP[gt.type_name]` 的比例；`mixed`/`unknown` 不计为正确。

按证据核心外接框的中心落入标注、一对一匹配，覆盖 6506/6873 个标注。此指标独立于复核框尺寸。

## 分类型召回

### τ=0.5

| 类型 | GT | TP | Recall |
| --- | --- | --- | --- |
| open | 1283 | 1192 | 0.9291 |
| short | 1028 | 996 | 0.9689 |
| mousebite | 1379 | 1180 | 0.8557 |
| spur | 1142 | 1073 | 0.9396 |
| copper | 1010 | 956 | 0.9465 |
| pin_hole | 1031 | 979 | 0.9496 |

### τ=0.33

| 类型 | GT | TP | Recall |
| --- | --- | --- | --- |
| open | 1283 | 1212 | 0.9447 |
| short | 1028 | 1001 | 0.9737 |
| mousebite | 1379 | 1204 | 0.8731 |
| spur | 1142 | 1097 | 0.9606 |
| copper | 1010 | 979 | 0.9693 |
| pin_hole | 1031 | 1011 | 0.9806 |

## 状态统计与配准失败原因

主 τ=0.5：`ok` 969，`no_candidate` 0，`registration_failed` 31。

| reason_code | 图像数 |
| --- | --- |
| LOW_SHIFT_OVERFLOW | 23 |
| LOW_SCORE | 8 |

## 复核反馈校准模拟

| 阶段 | TP | FP | FN | Recall | 误报每图 |
| --- | --- | --- | --- | --- | --- |
| 首次 | 6376 | 575 | 497 | 0.9277 | 0.5750 |
| 校准后 | 6377 | 541 | 496 | 0.9278 | 0.5410 |

- 图像数：1000；平均复筛次数：0.0690。
- 提案状态分布：`{"ok": 9, "partial": 80, "no_safe_change": 70, "insufficient_feedback": 902}`。
- 变好图像：9；变差图像：0。
- Recall 变化：0.0001；每图误报变化：-0.0340。

---

本结果由 evaluate.py 自动生成，未做人工修改。
