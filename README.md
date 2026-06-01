# Powered Land — AI Stack

Everything you need for the 12-week Campus Development Internship, in one place. Clone it, run one script, and the skills and agents are installed. No hunting through a catalog, no version names that don't resolve.

## What's in here

**Skills** (in `skills/`) — these build your finished files and run structured research:

| Skill | What it does |
|-------|--------------|
| `human-writing` | Fixes the writing on every prose deliverable so it reads like an analyst wrote it, not a chatbot. Use on everything. |
| `docx-official` | Builds formatted Word memos and reports (Verticals 1–3). |
| `xlsx-official` | Builds real, formula-driven Excel models (the finance rotation). |
| `pptx-official` | Builds the Week-12 capstone presentation. |
| `spreadsheet_builder` | The financial-modeling layer — pro forma structure, DCF/IRR, capital stack, sensitivity tables. Pair it with `xlsx-official`. |
| `market-researcher` | Competitive landscape, market sizing, and comparable-transaction benchmarks. Energy and finance rotations. |

**Agents** (in `agents/`) — focused specialists you call by name:

| Agent | Best for |
|-------|----------|
| `research-analyst` | Any substantive research — interconnection, PPA terms, comparables, entitlement, incentives, capstone synthesis. |
| `quant-analyst` | All financial models — pro forma, DCF/IRR, valuation, capital stack, scenarios. |
| `legal-advisor` | Regulatory context — PPA terms, FERC/pipeline rules, zoning, incentive pathways. Research only, not legal counsel. |
| `fact-checker` | Pre-submission review of every deliverable — facts, numbers, citations, internal consistency. |

You don't need any external connectors (MCPs): Claude Code already reads your files and searches the web on its own.

## Install

```bash
git clone https://github.com/nkernaghan/powered-land-ai-skills.git
cd powered-land-ai-skills
chmod +x install.sh
./install.sh
```

Then restart Claude Code. That's it — all six skills and four agents are live. Confirm by checking your skills/agents list.

### Manual install (if you'd rather not run the script)

```bash
cp -r skills/*  ~/.claude/skills/
cp    agents/*.md ~/.claude/agents/
```

## What actually uses up your usage limit

It isn't the number of tools installed. Two things eat a budget:

1. **Big tool outputs piling into context.** A full web page lands a large payload in the conversation and stays there the rest of the session. Pull what you need, not whole pages.
2. **Research agents fanning out — the real cost.** One thorough research pass spawns many sub-calls and can spend more than a whole afternoon of normal chat. The agents are the expensive part.

Habits that keep you inside the limit: one research pass at a time (no looping agents), and if you're running out on a Pro plan, ask about a Team seat.

## Quick test

In Claude Code, type:

> Use the quant-analyst to outline a phased development pro forma, then build it in Excel.

If you get a spreadsheet back, you're set.
