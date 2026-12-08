# EU-AI-Governance-check-

A reusable compliance check for every new app you build: it classifies each AI feature under the EU AI Act (Regulation (EU) 2024/1689, as amended by the Digital Omnibus on AI, July 2026) and turns the result into a build checklist.

It works as a Claude skill, so Claude runs the check for you while you design and build. It also works by hand, using the assessment template.

> This is guidance for builders, not legal advice. Anything that comes out as **Prohibited** or **High-risk** should go to a lawyer before launch.

## What's in here

| Path | What it is |
|---|---|
| `skills/eu-ai-act-guardrails/SKILL.md` | The skill: scope check, role, risk classification, obligations, design patterns, timeline |
| `templates/AI-ACT-CHECK.md` | Assessment template to copy into each new app repo and fill in |
| `templates/CLAUDE-snippet.md` | Lines to paste into a new app's `CLAUDE.md` so Claude runs the check automatically |
| `install.sh` | Copies the skill into `~/.claude/skills` so it's available in every project |

## How to use it on a new app

1. **Install the skill once** (Claude Code on your machine):
   ```bash
   git clone https://github.com/OWC-26/EU-AI-Governance-check-.git
   cd EU-AI-Governance-check-
   ./install.sh
   ```
   In the Claude app, add the skill from `skills/eu-ai-act-guardrails/SKILL.md` instead.

2. **In the new app's repo**, copy the template and the snippet:
   ```bash
   cp path/to/EU-AI-Governance-check-/templates/AI-ACT-CHECK.md docs/AI-ACT-CHECK.md
   cat path/to/EU-AI-Governance-check-/templates/CLAUDE-snippet.md >> CLAUDE.md
   ```

3. **Run the check** by asking Claude: *"Run the EU AI Act check on this app"*. It fills in `docs/AI-ACT-CHECK.md` per feature: risk class, role, triggering article, red flags, build checklist with dates, open questions.

4. **Re-run it** whenever a feature changes purpose, targets new users (e.g. employees, students, applicants) or before each release.

## The check in one glance

1. **In scope?** AI system + EU market, EU users or output used in the EU.
2. **Role?** Provider (you build/brand it), deployer (you use it), or both.
3. **Risk class per feature:** Prohibited (Art. 5) > High-risk (Art. 6, Annex III) > Transparency (Art. 50) > Minimal.
4. **Obligations** for that class, with the date they apply.

## Key dates (after Digital Omnibus)

| Date | What applies |
|---|---|
| 2 Feb 2025 | Prohibitions, AI literacy |
| 2 Aug 2025 | General-purpose AI model rules, penalties |
| 2 Aug 2026 | General application, Art. 50 transparency for new systems |
| 2 Dec 2026 | Art. 50(2) marking for systems on the market before 2 Aug 2026; ban on nudifier apps and CSAM |
| 2 Dec 2027 | High-risk rules for Annex III systems |
| 2 Aug 2028 | High-risk rules for AI in regulated products (Annex I) |
| 2 Aug 2030 | High-risk systems used by public authorities |

## Keeping it current

The Commission keeps issuing guidelines (prohibited practices, the AI system definition, high-risk examples) and a code of practice on labelling generated content. When something changes, update `SKILL.md` and note it in the change log below.

## Change log

- **2026-12-08** First version, based on the Official Journal text of Regulation (EU) 2024/1689 and the Digital Omnibus on AI amendments.
