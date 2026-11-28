# 金融类 Skills 候选审查

检索日期：2026-07-28  
检索方式：skills.sh 榜单、Skills CLI 关键词检索、项目页与仓库信誉核验。  
状态：三个优先候选已于 2026-07-28 安装并完成基本结构核验。

> Skills 是工作流程和代码能力，不是持牌资质。安装量、安全扫描和 GitHub stars 只能帮助筛选，不能证明投资结论正确。

## 安装记录

| Skill | D 盘实体目录 | 来源提交 | 状态 |
|---|---|---|---|
| backtest-expert | `D:\codex\skills\backtest-expert` | `62a16359964b80de118716b0b8cf27520d4e6dfe` | 已安装 |
| quantitative-research | `D:\codex\skills\quantitative-research` | `e8dcf4e8737921a10088bd5c9eb65e81f74c051f` | 已安装 |
| china-stock-analysis | `D:\codex\skills\china-stock-analysis` | `72994524d1c9ecfbbdf15eca9818037bba96d822` | 已安装历史版本 |

为保持 Codex 可发现性，`C:\Users\666666\.codex\skills\<skill-name>` 均为指向上述 D 盘实体目录的 Junction，不保存第二份重复文件。

`china-stock-analysis` 已于 2026-05-13 被源仓库主分支删除。本次使用删除前最后一个仍包含该目录的固定提交安装，因此版本可追溯，但不会自动包含后来可能出现的修复。使用其数据和结论时必须回到交易所、公司公告和基金正式披露复核。

运行依赖核验：`akshare 1.18.80`、`pandas 3.0.1`、`numpy 2.3.5` 已可导入；`data_fetcher.py --help` 在 Python UTF-8 模式下运行正常。依赖安装在 Codex 当前捆绑 Python 运行环境中。

## 已安装 Skills

### 1. backtest-expert

- 用途：回测设计、摩擦成本、压力测试、稳健性审查。
- 观察到的质量信号：约 1.3K 安装；仓库约 2.4K stars；Skills 页面显示三项安全审计通过。
- 适配度：高。与本项目“先验证、后模拟、再小规模”的量化规范一致。
- 风险：仍需逐文件审查；不能替代对中国市场交易规则和数据口径的本地化。
- 页面：https://www.skills.sh/tradermonty/claude-trading-skills/backtest-expert
- 安装命令：

```powershell
npx skills add https://github.com/tradermonty/claude-trading-skills --skill backtest-expert
```

### 2. quantitative-research

- 用途：统计检验、过拟合防护、量化研究方法。
- 观察到的质量信号：约 2.3K 安装；仓库约 116 stars；Skills 页面显示三项安全审计通过。
- 适配度：中高。适合未来量化研究，但应与回测模板和数据治理一起使用。
- 风险：角色描述不能替代方法验证；需检查具体脚本、依赖和默认假设。
- 页面：https://www.skills.sh/omer-metin/skills-for-antigravity/quantitative-research
- 安装命令：

```powershell
npx skills add https://github.com/omer-metin/skills-for-antigravity --skill quantitative-research
```

### 3. china-stock-analysis

- 用途：A 股筛选、财务分析、同行比较、估值和财务异常检查。
- 观察到的质量信号：约 12.6K 安装；仓库约 125 stars；中文输出；依赖 akshare。
- 适配度：中高，尤其适合低频 A 股研究。
- 重要风险：Skills 页面显示部分安全审计为警告；市场数据聚合源可能存在延迟、口径或可用性问题。安装前必须审计代码和网络访问，结论必须回到交易所/公司公告核验。
- 页面：https://www.skills.sh/sugarforever/01coder-agent-skills/china-stock-analysis
- 本次从固定历史提交安装：

```powershell
python install-skill-from-github.py --repo sugarforever/01coder-agent-skills --ref 72994524d1c9ecfbbdf15eca9818037bba96d822 --path skills/china-stock-analysis
```

## 条件候选

### longbridge-etf-analysis

- 用途：ETF 的产品、跟踪、流动性、折溢价和配置适配分析，覆盖美股及 A 股 ETF。
- 适配度：中。框架有用，但其数据源政策明显偏向 Longbridge 生态，应识别平台利益冲突并用独立一手来源复核。
- 页面：https://www.skills.sh/longbridge/skills/longbridge-etf-analysis

### longbridge-asset-allocation

- 用途：MPT、Black-Litterman、风险平价等配置分析，可结合账户数据。
- 适配度：中。适合教学和情景分析，不应把优化器输出当作唯一正确配置。
- 风险：可能连接券商账户和市场数据；默认只读，未单独授权不得启用交易。
- 页面：https://www.skills.sh/longbridge/skills/longbridge-asset-allocation

### quant-analyst

- 用途：时间序列、VaR/CVaR、组合优化、因子模型、蒙特卡洛。
- 观察到的质量信号：约 1.1K 安装，但仓库 stars 低于 100，按筛选规则保持谨慎。
- 页面：https://www.skills.sh/404kidwiz/claude-supercode-skills/quant-analyst

## 暂不建议

- 安装量很低、来源不清或只强调 BUY/HOLD/SELL 信号的 skills；
- 要求账户密码、浏览器 Cookie、助记词或不透明 API 凭据的工具；
- 自动下单、自动转账或默认具有写权限的交易工具；
- 把单一技术指标、情绪分数或黑箱模型直接转成买卖建议的工具；
- 安全扫描有警告且无法人工审查的工具。

## 建议使用顺序

1. 先使用本项目模板完成一份人工研究，建立可比较的基准。
2. 写回测时调用 `backtest-expert`。
3. 需要更系统的统计研究时调用 `quantitative-research`。
4. A 股研究可调用 `china-stock-analysis`，但必须标注其历史版本状态并核验数据依赖。
5. 只有在确实需要券商数据时才考虑 Longbridge 类工具，并保持只读权限。

安装前应保存审计记录：版本/提交哈希、文件清单、依赖、网络域名、需要的凭据、可写范围和卸载方法。
