# Personal Finance & Investing Knowledge Base

> 中文版说明见 [README.zh-CN.md](README.zh-CN.md).

A Markdown-based workspace for long-term personal finance learning, investment research, decision-making and review. The goal is **not** to predict the next winning stock, but to build a repeatable, auditable investing system that improves with experience. It is designed to be used together with an AI coding/research assistant (see `AGENTS.md` for the assistant's working rules).

> Educational and research use only. Nothing here is licensed investment, legal or tax advice, and no returns are promised.

## Getting started

1. Read the core knowledge base: [`knowledge/finance-knowledge-base.md`](knowledge/finance-knowledge-base.md).
2. Fill in the personal financial profile: [`personal/financial-profile.md`](personal/financial-profile.md) (ranges or ratios are fine for sensitive numbers).
3. Complete the Investment Policy Statement (IPS): [`personal/investment-policy-statement.md`](personal/investment-policy-statement.md).
4. Copy the [asset research template](templates/asset-research-note.md) for every asset you research.
5. Log every position change with the [investment decision log](templates/investment-decision-log.md).
6. Use the [quant strategy research template](templates/quant-strategy-research.md) for anything quantitative.
7. Follow the [research → decision → review workflow](workflows/research-decision-review.md).

## Repository structure

```text
├─ README.md / README.zh-CN.md
├─ AGENTS.md                  # working rules for the AI research assistant
├─ knowledge/                 # core finance & investing knowledge base
├─ personal/                  # financial profile + Investment Policy Statement (templates, not yet filled in)
├─ workflows/                 # research, decision and review workflow
├─ templates/                 # asset research, decision log, quant research templates
├─ references/                # source policy, candidate skills/tools
├─ scripts/                   # send-bark-notification.ps1 (push a report summary to the Bark iOS app)
└─ outputs/daily-brief/       # generated "financial morning brief" reports (Jul–Nov 2026)
```

## Core principles

- Survive first, then grow: cash flow, emergency fund, insurance and high-cost debt come before returns.
- Goals and asset allocation first, products second; understand risk before discussing returns.
- Keep facts, estimates, opinions and decisions separate.
- Never base a major decision on a single metric, model or source.
- Fees, taxes, slippage, liquidity and execution limits are part of real returns.
- A backtest is not the end of the evidence: out-of-sample tests, stress tests and paper trading are the minimum bar.
- Anything involving live prices, policy, tax or product rules must carry an "as-of" date and be re-verified.

## Tools & technologies

Markdown, PowerShell (Bark push-notification script), AI-assistant workflows.

## Not included

- `config/bark-endpoint.txt` – the private Bark push endpoint (contains a device key); excluded via `.gitignore`. Run `scripts/send-bark-notification.ps1 -Mode configure -Endpoint <your-endpoint>` to create it locally.
