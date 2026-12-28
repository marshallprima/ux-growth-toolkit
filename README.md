# UX Growth Toolkit

An Indonesia-focused UX Writing & Product Growth toolkit for product teams and UX writers.

## Purpose

This toolkit helps you work on both sides of product communication:

- **UX writing and product communication:** create, review, and improve interface copy and lifecycle messaging.
- **Product growth strategy:** evaluate feature mechanics, value propositions, activation, retention, conversion, monetization, and measurement.

It is designed to act as a strategic partner—not just a copy generator.

## Working principles

### Language and localization

- Agent reasoning and explanations default to English.
- Customer-facing copy should use the language appropriate to the target audience: natural Bahasa Indonesia, English, or bilingual.
- Indonesia is the primary market context, but do not assume every task targets Indonesia.
- Do not invent local consumer behavior, statistics, regulations, competitor practices, or channel costs.

### Evidence-aware work

Operate in one of two modes:

1. **Evidence available:** use analytics, research, feedback, and experiment results while stating limitations.
2. **Evidence limited:** work from briefs, requirements, screenshots, and stakeholder assumptions. Clearly distinguish facts, observations, assumptions, hypotheses, recommendations, and unknowns.

Never invent metrics, user quotes, research findings, or behavior. When data is missing, recommend proxy measures and a validation or instrumentation plan.

## Toolkit architecture

- `skills/ux-growth-toolkit/`: main orchestrator for complex tasks.
- `skills/release-note/`: dedicated release-note and changelog writing.
- `skills/ux-writing/`: optional bridge to your existing UX Writing methods; it should not replace or duplicate them.
- `.agents/skills/churn-prevention/`: original toolkit implementation for cancellation journeys, proactive retention, payment recovery, and churn measurement.
- `indonesia/`: shared Indonesia-first localization guidance.
- `contexts/`: reusable product, audience, brand voice, and measurement context.
- `references/`: shared working references and evidence labels.
- `scripts/`: installation helpers for upstream skills.

You can invoke specialist skills directly, or use the orchestrator when a task spans multiple disciplines.

## Upstream Marketing Skills

The toolkit is designed to work with these 23 upstream skills from [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills):

`product-marketing`, `customer-research`, `competitor-profiling`, `competitors`, `marketing-psychology`, `copywriting`, `copy-editing`, `emails`, `sms`, `image`, `cro`, `onboarding`, `popups`, `offers`, `paywalls`, `signup`, `churn-prevention`, `referrals`, `marketing-loops`, `ab-testing`, `analytics`, `launch`, and `pricing`.

The 22 approved upstream skill folders are vendored under `.agents/skills/`, including their reference and evaluation files. The upstream `churn-prevention` folder is intentionally not imported because the installer reported a Critical Snyk warning whose detailed findings could not be retrieved. Instead, this repository contains an independently authored `churn-prevention` implementation with its own references. It uses selected retention concepts from the reviewed material while omitting unsupported benchmarks, fixed retry schedules, and unverified legal/provider claims. The upstream source for installed skills is pinned in `skills-lock.json`.

## Restore upstream skills

The 22 approved upstream skills are recorded in `skills-lock.json`, including their exact upstream commits and content hashes. After cloning or pulling the repository, restore the locked skills with:

```bash
bash scripts/install-upstream.sh
```

On Windows PowerShell, run:

```powershell
npx.cmd skills install --frozen-lockfile
```

The frozen restore verifies the lockfile and does not move the upstream skill versions. The original upstream `churn-prevention` skill is intentionally excluded; the separately authored replacement remains tracked at `.agents/skills/churn-prevention/`.

## Compatibility

GitHub is the source of truth for this toolkit. Each AI app or agent still needs to support the Agent Skills format and be configured to install or load the repository's skills. A GitHub repository alone does not automatically activate skills across AI products.

## Provenance and licensing

Custom toolkit materials are maintained in this repository. Upstream Marketing Skills remain the work of their original authors and are installed from their source repository. The upstream repository is MIT-licensed. See `THIRD_PARTY_NOTICES.md` for the included copyright and license notice. See `references/upstream-skill-security-review.md` for the installation audit summary and the decision to use an original churn-prevention implementation.


## Repository hygiene

- `.gitattributes` keeps text files on LF line endings across operating systems.
- `.gitignore` excludes local environment files, common private-key files, operating-system clutter, and temporary editor files.
