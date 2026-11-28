# 个人金融投资知识库

创建日期：2026-07-28  
定位：面向个人长期学习、研究、决策与复盘的金融投资工作台。

本项目不追求“预测下一只上涨的股票”，而是建立一套可重复、可审计、能随着经验更新的投资系统。任何具体投资结论都必须结合个人现金流、目标期限、风险承受能力、产品规则和当时市场数据重新评估。

## 从这里开始

1. 阅读 [金融投资核心知识库](knowledge/finance-knowledge-base.md)。
2. 填写 [个人财务画像](personal/financial-profile.md)，敏感数字可以使用区间或比例。
3. 完成 [投资政策书 IPS](personal/investment-policy-statement.md)，在市场波动前写下规则。
4. 每次研究资产时复制 [资产研究模板](templates/asset-research-note.md)。
5. 每次改变仓位前记录 [投资决策日志](templates/investment-decision-log.md)。
6. 涉及量化时强制使用 [量化策略研究模板](templates/quant-strategy-research.md)。
7. 按 [研究、决策与复盘工作流](workflows/research-decision-review.md) 执行。

## 项目地图

```text
personal-finance-kb/
├─ README.md
├─ AGENTS.md
├─ knowledge/
│  └─ finance-knowledge-base.md
├─ personal/
│  ├─ financial-profile.md
│  └─ investment-policy-statement.md
├─ workflows/
│  └─ research-decision-review.md
├─ templates/
│  ├─ asset-research-note.md
│  ├─ investment-decision-log.md
│  └─ quant-strategy-research.md
├─ references/
│  ├─ source-policy.md
│  └─ skills-candidates.md
├─ data/
└─ outputs/
```

`data/` 用于后续保存经过来源说明的数据；`outputs/` 用于保存组合报告、研究报告和回测报告。

## 核心原则

- 先生存，再增值：现金流、应急金、保险和高成本负债优先于投资收益。
- 先目标与资产配置，再选产品；先理解风险，再讨论收益。
- 事实、估计、观点和决策必须分开记录。
- 不用单一指标、单一模型或单一信息源做重大决策。
- 不因上涨证明自己正确，也不因短期下跌自动证明自己错误。
- 费用、税费、滑点、流动性和执行限制都是真实收益的一部分。
- 量化回测不是证据终点；样本外、压力测试和模拟盘是最低门槛。
- 涉及实时行情、政策、税务、产品规则时，必须标明“截至日期”并重新核验。

## 当前状态

- 已建立：知识框架、个人画像、IPS、研究模板、决策日志、量化模板、来源政策。
- 尚未填写：你的目标、现金流、负债、风险容量、现有持仓、市场范围和投资经验。
- 已安装：`backtest-expert`、`quantitative-research`、`china-stock-analysis`。来源、版本和风险说明见 [skills-candidates.md](references/skills-candidates.md)。

> 本知识库用于教育、研究和辅助决策，不构成持牌投资、法律或税务意见，也不承诺收益。重大或不可逆决策应咨询具备相应资质的专业人士。
