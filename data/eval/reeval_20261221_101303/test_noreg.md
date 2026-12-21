# DeepPCB 离线评测结果（split=test，正式结果）

- 配置哈希：`7f46d71cb6456835`
- 划分来源：`official`
- 创建时间：`2026-12-21T10:30:18+08:00`
- 环境：Python `3.12.14`，OpenCV `4.14.0`，NumPy `2.3.5`，平台 `Windows-11-10.0.22000-SP0`
- 数据根目录（运行时）：`D:\harness\datasets\DeepPCB`
- 命令：`python.exe evaluate.py --deeppcb-root D:\harness\datasets\DeepPCB --config data\eval\reeval_20261221_101303\config.toml --split test --no-register --out data\eval\reeval_20261221_101303\test_noreg.json`

## 主结果

| τ | 图像数 | Recall | Precision | F1 | 误报每图 | 方向归因准确率 | 中位耗时(ms) | p95(ms) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 500 | 0.9478 | 0.8393 | 0.8902 | 1.1400 | 1.0000 | 14.1 | 18.5 |
| 0.33 | 500 | 0.9519 | 0.8429 | 0.8941 | 1.1140 | 0.9997 | 14.1 | 18.5 |

> 方向归因准确率的计算口径：匹配候选中 `candidate.polarity == POLARITY_GROUP[gt.type_name]` 的比例；`mixed`/`unknown` 不计为正确。

按证据核心外接框的中心落入标注、一对一匹配，覆盖 2990/3140 个标注。此指标独立于复核框尺寸。

## 分类型召回

### τ=0.5

| 类型 | GT | TP | Recall |
| --- | --- | --- | --- |
| open | 659 | 592 | 0.8983 |
| short | 478 | 434 | 0.9079 |
| mousebite | 586 | 551 | 0.9403 |
| spur | 483 | 468 | 0.9689 |
| copper | 464 | 463 | 0.9978 |
| pin_hole | 470 | 468 | 0.9957 |

### τ=0.33

| 类型 | GT | TP | Recall |
| --- | --- | --- | --- |
| open | 659 | 595 | 0.9029 |
| short | 478 | 435 | 0.9100 |
| mousebite | 586 | 555 | 0.9471 |
| spur | 483 | 470 | 0.9731 |
| copper | 464 | 464 | 1.0000 |
| pin_hole | 470 | 470 | 1.0000 |

## 状态统计与配准失败原因

主 τ=0.5：`ok` 500，`no_candidate` 0，`registration_failed` 0。

---

本结果由 evaluate.py 自动生成，未做人工修改。
