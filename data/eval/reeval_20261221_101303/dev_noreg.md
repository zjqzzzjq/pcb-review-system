# DeepPCB 离线评测结果（split=dev，正式结果）

- 配置哈希：`7f46d71cb6456835`
- 划分来源：`official`
- 创建时间：`2026-12-21T10:30:04+08:00`
- 环境：Python `3.12.14`，OpenCV `4.14.0`，NumPy `2.3.5`，平台 `Windows-11-10.0.22000-SP0`
- 数据根目录（运行时）：`D:\harness\datasets\DeepPCB`
- 命令：`python.exe evaluate.py --deeppcb-root D:\harness\datasets\DeepPCB --config data\eval\reeval_20261221_101303\config.toml --split dev --no-register --shift-set --out data\eval\reeval_20261221_101303\dev_noreg.json`

## 主结果

| τ | 图像数 | Recall | Precision | F1 | 误报每图 | 方向归因准确率 | 中位耗时(ms) | p95(ms) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 1000 | 0.9412 | 0.8178 | 0.8752 | 1.4410 | 0.9997 | 14.2 | 16.7 |
| 0.33 | 1000 | 0.9562 | 0.8308 | 0.8891 | 1.3380 | 0.9986 | 14.2 | 16.7 |

> 方向归因准确率的计算口径：匹配候选中 `candidate.polarity == POLARITY_GROUP[gt.type_name]` 的比例；`mixed`/`unknown` 不计为正确。

按证据核心外接框的中心落入标注、一对一匹配，覆盖 6588/6873 个标注。此指标独立于复核框尺寸。

## 分类型召回

### τ=0.5

| 类型 | GT | TP | Recall |
| --- | --- | --- | --- |
| open | 1283 | 1182 | 0.9213 |
| short | 1028 | 991 | 0.9640 |
| mousebite | 1379 | 1212 | 0.8789 |
| spur | 1142 | 1091 | 0.9553 |
| copper | 1010 | 991 | 0.9812 |
| pin_hole | 1031 | 1002 | 0.9719 |

### τ=0.33

| 类型 | GT | TP | Recall |
| --- | --- | --- | --- |
| open | 1283 | 1202 | 0.9369 |
| short | 1028 | 1000 | 0.9728 |
| mousebite | 1379 | 1225 | 0.8883 |
| spur | 1142 | 1105 | 0.9676 |
| copper | 1010 | 1010 | 1.0000 |
| pin_hole | 1031 | 1030 | 0.9990 |

## 状态统计与配准失败原因

主 τ=0.5：`ok` 1000，`no_candidate` 0，`registration_failed` 0。

## 合成偏移集

原图取自 dev 划分。

- 图像数：100；偏移规则：`(2,-1)/(3,2)`。
| τ | Recall | 误报每图 | 状态统计 | 中位耗时(ms) | p95(ms) |
| --- | --- | --- | --- | --- | --- |
| 0.5 | 0.8973 | 11.1700 | {"ok": 100, "no_candidate": 0, "registration_failed": 0} | 16.3 | 25.3 |
| 0.33 | 0.9387 | 10.8800 | {"ok": 100, "no_candidate": 0, "registration_failed": 0} | 16.3 | 25.3 |

---

本结果由 evaluate.py 自动生成，未做人工修改。
