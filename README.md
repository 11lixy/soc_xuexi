# soc运营规则编写

SOC 检测规则实践作品集（2026-12-23 → 2027-01-31）。

- 环境：本地 Windows VM + Sysmon + Atomic Red Team + Splunk Enterprise 试用版 + sigma-cli / chainsaw
- 数据：自建攻击日志 + 公开数据集（EVTX-ATTACK-SAMPLES / BOTS），仅用于自有实验环境

## 目录分类

```text
soc运营规则编写/
├── README.md                  # 本说明
├── LOG.md                     # 每日交付与验收记录
├── 01-计划与文档/
│   ├── soc-lab-plan.md        # 40 天每日计划（Markdown）
│   ├── 40天计划表.xlsx        # 计划表格，状态列可下拉更新
│   ├── 40天计划表.docx        # 计划表格 Word 版
│   ├── acceptance-rubric.md   # 每日验收标准
│   ├── setup-guide.md         # 环境搭建步骤
│   └── rule-targets.md        # 10 条单事件 + 4 条阈值规则目标
├── 02-模板/                   # 每日交付模板.docx、日报/研判/Sigma/Splunk/工单模板
├── 03-规则库/                 # Sigma 规则 .yml + 转换出的 SPL
├── 04-研判报告/               # 5 份研判报告
├── 05-误报调优/               # 误报统计、before/after、调优总结
├── 06-样本数据/               # EVTX 样本、公开数据集
├── 07-工具脚本/               # 校验与验证脚本
├── 08-每日交付/               # 每日 Word 交付文档
└── 09-工单/                   # 工单字段设计、工单流转记录与截图
```

## 进度

| 阶段 | 状态 | 说明 |
|---|---|---|
| P0 准备 | 进行中 | |
| P1 环境与数据 | 待开始 | |
| P2 单事件规则 | 待开始 | |
| P3 阈值告警 | 待开始 | |
| P4 真实样本验证 | 待开始 | |
| P5 研判报告 | 待开始 | |
| P6 收尾 | 待开始 | |

## 规则清单

| 编号 | 技术 | 规则名 | 数据源 | 验证 | 误报处理 |
|---|---|---|---|---|---|
| | | | | | |

## 量化成果（1 月底填写）

- Sigma 规则：N 条，覆盖 N 个 ATT&CK 技术
- Splunk 告警规则：4 条
- 研判报告：5 份
- 误报调优：N 条规则命中数从 X 降至 Y

## 复现方式

1. 本地建 VM，装 Sysmon + Atomic Red Team（见 `01-计划与文档/setup-guide.md`）
2. 装 Splunk Enterprise 试用，接入 Windows 日志
3. `pip install sigma-cli`，`sigma check` / `sigma convert -t splunk`（规则放在 `03-规则库/`）
4. 对 `06-样本数据/` 中的公开样本或 Atomic 产生的 EVTX 回放验证
