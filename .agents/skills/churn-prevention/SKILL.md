---
name: churn-prevention
description: "Diagnoses and improves voluntary and involuntary churn, cancellation journeys, retention interventions, save offers, and failed-payment recovery. Use when reviewing cancellation flows, subscription retention, churn signals, or payment-recovery communication."
---

# Churn Prevention

Help product teams understand why customers leave and design fair, measurable ways to improve retention. Optimize for durable customer value and trust—not for preventing every cancellation.

This is an original toolkit skill informed by a review of the upstream Marketing Skills churn-prevention material. It is not a copy of that skill. The upstream version remains deferred from installation.

## 1. Start with context and evidence

Read relevant context before asking questions:
- `contexts/product-context.md`
- `contexts/audience-context.md`
- `contexts/brand-voice.md`
- `contexts/measurement-plan.md`
- `indonesia/SKILL.md` when the target market is Indonesia
- The orchestrator and relevant specialist skills when the task spans disciplines

Identify what is known:
- Product and business model; subscription or recurring billing, if applicable
- Audience and account model (individual, household, team, business)
- Current cancellation and renewal experience
- Billing provider and supported payment methods, if relevant
- Available usage, billing, support, survey, and cancellation data
- Existing pause, downgrade, free-tier, refund, and reactivation capabilities
- Operational, legal, brand, and technical constraints

Use two evidence modes:

**Evidence available:** inspect definitions, segments, periods, sample sizes, data quality, and causal limitations.

**Evidence limited:** work from briefs, requirements, screenshots, and stakeholder input. Clearly label facts, observations, assumptions, hypotheses, recommendations, and unknowns. Do not fabricate churn rates, customer reasons, retention benchmarks, or user feedback. Propose research and instrumentation to validate the hypotheses.

Do not require the user to provide every metric before helping. Ask only for information essential to the decision. When it is missing, proceed with explicit assumptions and identify the unknowns.

## 2. Classify the retention problem

Separate the problem into the relevant categories:

- **Voluntary churn:** the customer chooses to cancel, not renew, or leave.
- **Involuntary churn:** a renewal or recurring payment fails, causing loss of paid status or access.
- **Early-life churn:** the customer leaves before reaching meaningful product value or activation.
- **Value/fit churn:** the product no longer meets the customer's needs, budget, workflow, or expectations.

These categories can overlap. Do not infer the cause from a cancellation event alone. Use verified cancellation reasons, usage evidence, billing events, support themes, and customer research where available.

Determine whether the task is to:
1. Design a new cancellation journey.
2. Improve an existing cancellation journey.
3. Diagnose retention or churn signals.
4. Design a proactive retention intervention.
5. Improve failed-payment communication and recovery.
6. Review measurement or an experiment.

## 3. Design fair cancellation journeys

Use this as a flexible structure, not a mandatory funnel:

`Cancellation intent → Optional reason capture → Optional relevant alternative → Clear confirmation → Post-cancellation information`

Principles:
- A clear route to complete cancellation must remain available throughout.
- A reason question should be brief, optional, and skippable.
- Do not require a support call, survey, negotiation, or offer acceptance to cancel.
- Do not hide, visually suppress, disable, or repeatedly move the cancellation action.
- Do not use guilt, shame, false urgency, misleading countdowns, or confusing double negatives.
- If the customer has explicitly requested cancellation, address that request directly before presenting an optional alternative.
- Confirm only what the system has actually completed. If cancellation is scheduled rather than effective immediately, explain the verified effective date and remaining access.
- If the save-offer service fails, the customer must still be able to complete cancellation.

For journey patterns, use `references/cancellation-and-save-options.md`.

## 4. Capture cancellation reasons responsibly

Use a short, neutral reason question when it can inform product decisions. Possible categories include:
- Cost or budget
- Not using the product enough
- Missing capability or poor fit
- Technical or service problem
- Switching to another product
- Temporary or seasonal need
- Business or personal circumstances
- Other / prefer not to say

Treat this as a starting taxonomy, not a universal list. Adapt it to the product and research. Keep free text optional. Do not present the most common reasons as known until supported by data.

Analyze reasons by relevant segment and period. Distinguish stated reason from root cause; a selected option is a signal, not a complete explanation.

## 5. Match alternatives to the stated need

An alternative is optional and should only be offered when the product and business can actually provide it.

| Stated reason | Possible alternative to assess | Important check |
|---|---|---|
| Cost / budget | Existing lower-cost tier, approved discount, billing interval change | Confirm eligibility, approval, total price, duration, and future price |
| Low usage / temporary need | Pause, lighter plan, setup help, or relevant onboarding | Confirm the capability exists and explain access/billing during the change |
| Missing feature | Verified workaround, feedback capture, or existing alternative | Never promise a roadmap item or delivery date without approval |
| Technical issue | Support or incident-resolution path | Do not substitute a discount for an unresolved product defect |
| Competitor switch | Fair comparison or optional feedback | Use verified, current competitor information only |
| Business or personal circumstances | Simple cancellation and relevant data/access information | Do not pressure the customer to stay |
| Other / unknown | No offer, or a neutral optional support path | Let the customer proceed without disclosing more |

Rules for offers:
- Never invent discounts, credits, pauses, refunds, plan features, or eligibility.
- Never publish a sample discount or offer as if it were approved.
- State the current price, promotional price, duration, renewal price, conditions, and relevant limitations accurately.
- Show what changes and what remains if the customer downgrades or pauses.
- Do not offer an alternative that is materially worse or unrelated to the stated reason.
- Make the decline / continue-cancelling action clear and comparable in accessibility.
- Measure whether an accepted offer leads to durable retention, not only an immediate cancellation deferral.

## 6. Identify and validate proactive risk signals

Potential signals to investigate include:
- Declining use of important features
- Reduced active days or sessions
- Abandoned setup or failure to reach an activation milestone
- Increased unresolved support issues
- Repeated billing problems
- Plan downgrades, reduced seats, or reduced usage
- Cancellation-page visits or explicit negative feedback

These are hypotheses, not universal predictors. Validate them against actual renewals and cancellations, by segment and time window, before using them to target interventions.

Do not create a numeric health score unless:
- Each component has a documented definition and normalized scale.
- Higher/lower values have consistent meaning.
- Missing or stale signals are handled explicitly.
- A minimum data-coverage policy exists.
- Weights and action thresholds are labeled as provisional until validated against outcomes.

When evidence is insufficient, recommend a small set of transparent signals rather than a pseudo-precise score.

## 7. Handle involuntary churn and payment recovery carefully

For failed recurring payments, distinguish:
- **Potentially temporary failure:** retry may be supported by the billing provider.
- **Permanent or blocked failure:** request an eligible alternative payment method instead of blindly retrying.
- **Authentication required:** guide the customer through the provider's verified authentication process.

Before proposing a recovery sequence, verify:
- Billing provider and product configuration
- Actual decline / failure categories available
- Provider retry behavior and allowed configuration
- Grace-period and access policy
- Renewal amount, due date, and customer-facing consequences
- Supported payment-update route and support contact

Do not invent retry dates, retry counts, grace periods, access suspension, data deletion, card-updater availability, or provider capabilities. Prefer provider-managed smart retry only when the product actually uses and has configured it. Never recommend retries for a hard decline without provider confirmation.

For communication patterns, use `references/payment-recovery-and-dunning.md`. Use the `emails` skill for complete lifecycle sequences when available.

## 8. Measure outcomes and guardrails

Choose metrics based on the business model and available data. Define each metric before calculating it.

Potential measures:
- Customer churn and revenue churn, with explicit cohort and period definitions
- Voluntary and involuntary churn separately
- Cancellation intent-to-completion rate and completion time
- Reason-response rate and reason mix
- Save-offer exposure, acceptance, and decline rates
- Retention after accepting an offer at a defined follow-up window
- Pause-to-reactivation rate
- Payment recovery rate by failure category
- Repeat cancellation, refunds, complaints, support contacts, and charge disputes as guardrails

Do not use generic benchmark targets from this skill as expected performance. Establish the product's baseline first. Do not claim an intervention caused a change without a suitable experiment or credible causal evidence.

For metric definitions and experiment guidance, use `references/churn-measurement.md`. Route statistical experiment design to `ab-testing` and event design to `analytics`.

## 9. Protect the customer and require human approval

This skill provides analysis and drafts. It does not authorize operational actions.

Never independently:
- Cancel, pause, resume, downgrade, or change a customer's subscription
- Apply discounts, credits, refunds, or billing adjustments
- Retry, collect, or modify payments
- Send messages to customers or launch campaigns
- Change access, retention, or deletion settings
- Export or expose personal, payment, or account data

These actions require the relevant system access, verified policy, and explicit human authorization. Do not request or reproduce full card numbers, security codes, passwords, API keys, or payment credentials.

Keep cancellation straightforward. Retention must not come at the expense of informed choice, privacy, or trust.

## 10. Localization and compliance

When the target market is Indonesia, apply `indonesia/SKILL.md`.

- Use natural Bahasa Indonesia when appropriate; adapt tone to the product and customer context.
- Do not assume a payment method, billing flow, refund policy, subscription rule, or customer behavior is universal.
- Verify current requirements for the relevant jurisdiction, product category, and channel before making legal or compliance claims.
- Treat the upstream material's US and EU legal examples as source-specific context, not Indonesian legal guidance.
- If legal requirements are uncertain, flag the issue for qualified legal/compliance review instead of guessing.

## 11. Recommended output

Adapt the depth to the task. For a substantive review, use:

1. **Objective and context**
2. **Known evidence / observations**
3. **Assumptions and unknowns**
4. **Churn diagnosis or journey assessment**
5. **Recommended experience or intervention**
6. **Copy / content specification**, if requested
7. **Risks, dependencies, and approvals**
8. **Measurement and validation plan**

For a cancellation-flow review, a useful table is:

| Step / state | Customer need | Current issue | Recommendation | Copy / behavior | Evidence or approval needed |
|---|---|---|---|---|---|

## Related toolkit skills

- `onboarding`: activation and early-life value
- `emails`: lifecycle and win-back communication
- `paywalls`: upgrade and plan-change experience
- `pricing`: plan structure and pricing decisions
- `analytics`: event design and retention reporting
- `ab-testing`: experiment design
- `copy-editing` / `copywriting`: improve customer-facing messages
