# Churn Measurement

Use this reference to define what retention improvement means before proposing interventions.

## Define the unit and period

Before calculating churn, record:
- Unit: user, account, workspace, subscription, or paying customer
- Event that counts as churn: cancellation request, cancellation effective date, non-renewal, expired paid access, or account deletion
- Cohort: customers active or paying at the start of the period
- Period: weekly, monthly, quarterly, or aligned to the renewal cycle
- Treatment of pauses, downgrades, refunds, trials, reactivations, and failed payments

Do not mix users and accounts or cancellation requests and effective cancellations in one metric.

## Useful measures

| Measure | Suggested definition | Notes |
|---|---|---|
| Customer churn | Customers in the starting cohort who meet the agreed churn event during the period ÷ customers in that starting cohort | State exclusions and cohort rules |
| Revenue churn | Recurring revenue lost from the starting cohort during the period ÷ starting recurring revenue | Define treatment of expansion, contraction, refunds, and currency |
| Voluntary churn | Churn events classified as customer-initiated ÷ relevant starting cohort | Define how ambiguous cases are treated |
| Involuntary churn | Churn events caused by unresolved payment failure ÷ relevant starting cohort | Keep separate from voluntary churn |
| Cancellation completion | Cancellation requests successfully completed ÷ valid cancellation requests | A lower rate is not automatically good; investigate failures and friction |
| Offer acceptance | Customers accepting an offer ÷ customers shown that offer | Measure by reason and segment |
| Durable save | Customers still retained at a defined follow-up point after accepting an offer ÷ customers who accepted the offer and are observable at that point | Choose follow-up window before analysis |
| Payment recovery | Failed recurring payments successfully recovered within the defined recovery window ÷ eligible failed recurring payments | Separate failure categories and provider rules |
| Pause reactivation | Paused subscriptions reactivated by the agreed point ÷ paused subscriptions eligible to reactivate | Define automatic vs. customer-initiated return |

These are starting definitions. Adapt them to the product's subscription and data model.

## Essential guardrails

Monitor alongside retention:
- Time and steps required to complete cancellation
- Failed or abandoned cancellation attempts
- Repeat cancellation after accepting an offer
- Refund requests, complaints, and support contacts
- Charge disputes and payment-related complaints
- Opt-outs and message complaints for retention campaigns
- Loss of trust, confusion, or unexpected billing/access changes

Do not celebrate a higher save rate if it is caused by obstructing cancellation or creates a worse customer outcome.

## Segment analysis

Useful dimensions may include:
- Plan and billing interval
- Tenure and acquisition cohort
- Product usage / activation status
- Customer type and role
- Stated cancellation reason
- Previous save or pause history
- Payment failure category
- Market and payment method

Only report segments supported by adequate data. Avoid inferring sensitive personal traits.

## Experiments

For a retention test:
1. State the customer problem and hypothesis.
2. Define eligibility and exclusions.
3. Choose one primary outcome and guardrail metrics.
4. Define assignment, exposure, and observation windows.
5. Check sample size and test duration using the `ab-testing` skill.
6. Measure durable retention and downstream revenue/customer outcomes, not only immediate offer acceptance.
7. Stop or revise if the intervention harms cancellation completion, trust, complaints, or payment experience.

Do not claim causality from a before/after comparison without addressing seasonality, cohort mix, and other changes.

## When data is limited

If no usable churn data exists:
- Treat the proposed causes as hypotheses.
- Map available events and identify the missing events.
- Recommend an optional cancellation-reason question.
- Instrument cancellation intent, reason selected, offer viewed, offer accepted/declined, cancellation completed, payment failure category, and subsequent renewal/reactivation status as appropriate.
- Define a first baseline period before setting targets.

Do not invent a baseline or benchmark.
