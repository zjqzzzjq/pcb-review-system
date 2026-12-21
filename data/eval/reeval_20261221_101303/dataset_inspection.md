## 3. 目录布局（实测）

数据集根目录：`DeepPCB/`（由 `inspect_dataset.py` 读取，文档不记录本机绝对路径）。

```text
DeepPCB/
├── PCBData/
│   ├── group00041/
│   ├── group12000/
│   ├── group12100/
│   ├── group12300/
│   ├── group13000/
│   └── …（其余 8 项省略）
├── evaluation/
│   ├── gt.zip
│   ├── readme.txt
│   ├── rrc_evaluation_funcs.py
│   └── script.py
├── fig/
│   ├── result/
│   │   └── …（其余 3 项省略）
│   ├── tools/
│   ├── CountPCB.png
│   ├── template.jpg
│   └── test.jpg
├── tools/
│   ├── PCBAnnotationTool/
│   │   └── …（其余 12 项省略）
│   ├── examples/
│   └── README.md
├── LICENSE
└── …（其余 1 项省略）
```

- 整个根目录文件计数：`.jpg` 3017，`.jpeg` 0，`.png` 4，`.txt` 1504。
- `PCBData/` 内文件计数：`.jpg` 3001，`.jpeg` 0，`.png` 0，`.txt` 1502。
- 模板图 1501 张、待检图 1500 张、标注 1500 个；完整图对 **1500** 对。少量异常计数：只有模板 1、只有待检 0、仅有标注 0、图对缺标注 0。

## 4. 图像属性（实测）

- 模板图全量 1500 张的尺寸分布：640×640: 1500 张。
- 全量图像（3001 张）尺寸分布：640×640: 3001 张；解码失败 0 张。
- 全量通道数：`{'1': 2939, '3': 62}`（“1” 为 2D 灰度，“3” 为 3 通道）；dtype：`{'uint8': 3001}`。3 通道图中 **61 张三通道完全相同、1 张通道有差异**。
- 均匀抽样 50 对：模板/待检尺寸一致 50/50；抽样视图（2D 记 1 通道）通道数 `{'1': 98, '3': 2}`。
- 抽样模板尺寸：640×640: 50 张。

## 5. 标注格式（实测）

- 标注文件 1500 个，空文件 0 个；每文件行数 min/median/max/mean = 1/7.0/15/6.68。
- 分隔符判定（逐行计数）：`{'whitespace': 10013}`；列数分布：`{5: 10013}`。
- 每行列数应为 5；坐标与类别均为整数（非整数计数 0）。
- x1<x2 比例 10013/10013；y1<y2 比例 10013/10013；负坐标 0；越界 0；坏行/列数错误 0。
- 原始 type_id 集合：`[1, 2, 3, 4, 5, 6]`；类别名映射依据：仓库 `README.md` 原文 “0-background (not used), 1-open, 2-short, 3-mousebite, 4-spur, 5-copper, 6-pin-hole”；标注工具 `tools/PCBAnnotationTool/mainwindow.cpp` 按整数 `type_` 写入。
- 首 3 行原文：

```text
466 441 493 470 3
454 300 493 396 2
331 248 364 283 4
```

- 坐标语义：实测标注的 `x2`/`y2` 为**闭区间**右下角（标注工具把坐标截断到 `width-1`）；`pcbdata.GTBox` 已统一 `x2+1, y2+1` 转为半开区间。

## 6. 统计（实测）

- 列表内完整图对数量：1500。
- 类别直方图：`{'mousebite': 1965, 'short': 1506, 'spur': 1625, 'copper': 1474, 'pin_hole': 1501, 'open': 1942}`。
- 每图缺陷数：min=1，median=7.0，max=15，mean=6.68。
- 空标注文件数量：0。

## 7. 划分（实测）

- 官方列表存在：是；来源：`official`；`is_official=True`。
- `trainval.txt`：1000 行。前 3 行：

```text
group20085/20085/20085000.jpg group20085/20085_not/20085000.txt
group20085/20085/20085001.jpg group20085/20085_not/20085001.txt
group20085/20085/20085002.jpg group20085/20085_not/20085002.txt
```

- `test.txt`：500 行。前 3 行：

```text
group20085/20085/20085291.jpg group20085/20085_not/20085291.txt
group20085/20085/20085292.jpg group20085/20085_not/20085292.txt
group20085/20085/20085293.jpg group20085/20085_not/20085293.txt
```

- 划分计数：`{'dev': 1000, 'test': 500}`（官方列表存在且可解析时以列表为准）。

## 8. 极性映射验证（实测）

- 开发集 GT 框 6873 个，有效计算 6873 个，跳过 0 个。

| 类型 | 极性组 | 框数 | mean>+5 | mean<-5 | neutral | 铜亮假设下的预期符号 | 与铜亮假设一致率 |
|---|---|---:|---:|---:|---:|---|---:|
| open | missing | 1283 | 99.1% | 0.0% | 0.9% | negative | 0.0% |
| short | extra | 1028 | 0.2% | 98.7% | 1.1% | positive | 0.2% |
| mousebite | missing | 1379 | 90.7% | 2.0% | 7.3% | negative | 2.0% |
| spur | extra | 1142 | 1.2% | 94.7% | 4.0% | positive | 1.2% |
| copper | extra | 1010 | 0.1% | 99.7% | 0.2% | positive | 0.1% |
| pin_hole | missing | 1031 | 98.4% | 0.5% | 1.2% | negative | 0.5% |

- `copper_is_bright` 建议：`False`（missing 类框内 mean(test-template) 多数为正，extra 类多数为负）。
- 计数核对：missing 类负向 33 / 正向 3536；extra 类正向 17 / 负向 3104。
- 结论：按架构书 9.2 的极性组映射、但采用 `copper_is_bright=true` 时，实测符号方向整体相反；因此**极性组映射保持不变**，而 `copper_is_bright` 应为 `false`（DeepPCB 中铜呈暗色）。集成版的默认配置已采用该方向。
