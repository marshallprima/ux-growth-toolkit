# Payment Recovery and Dunning

This reference covers customer communication and decision support for failed recurring payments. It does not prescribe a universal retry schedule or provider configuration.

## First classify the payment event

| Category | Meaning to verify | Appropriate next step to assess |
|---|---|---|
| Temporary / soft failure | The provider indicates the failure may be temporary | Use provider-supported retry behavior and clearly explain next steps |
| Permanent / hard failure | The provider indicates the payment method cannot be retried successfully | Ask the customer to use an eligible alternative payment method |
| Authentication required | Customer action such as 3-D Secure is needed | Provide the verified authentication or payment-update route |
| Unknown / ambiguous | Available event data does not establish the cause | Avoid guessing; provide a neutral payment-update path or support route |

Use the actual billing provider's event and decline taxonomy. Do not infer failure type from a generic message alone.

## Pre-renewal communication

A reminder may be appropriate when the product has reliable renewal and payment-method data.

Before drafting, verify:
- Renewal date and amount
- Whether the reminder is required by policy or law
- Which payment method description may safely be shown
- Whether the customer can update the method in-app
- The actual support route

Do not include full card details. At most use a provider-approved masked descriptor.

## Failed-payment communication sequence

Use the provider's configured retry schedule and access policy to determine timing. The stages below are conceptual, not fixed dates.

1. **Initial notice:** state that the payment was unsuccessful, identify the relevant subscription/amount/date only when verified, and offer a secure update route.
2. **Reminder:** explain that the issue remains unresolved and repeat the next useful action.
3. **Access-change notice:** send only when a verified policy says access will change; state the exact effective date and consequence.
4. **Final status:** accurately confirm whether payment recovered, access changed, or the subscription status changed.

Avoid:
- Blaming or shaming the customer
- Inventing retry attempts or deadlines
- Claiming access is safe or at risk without checking the actual policy
- Threatening data deletion unless the policy and date are verified
- Asking the customer to send card numbers or security codes by email/chat

## Payment update experience

A good payment-update path should:
- Use the provider's secure, verified destination
- Explain why the customer is being asked to act
- State whether access is currently affected only when confirmed
- Offer a support route if the update fails
- Confirm completion only after receiving a successful status from the billing system

## Retry and access safeguards

- Do not retry a failure the provider classifies as permanent unless the provider explicitly supports a recovery process.
- Do not blindly retry authentication-required failures.
- Prefer the billing provider's configured retry logic over a generic schedule.
- Do not change grace periods, access, or cancellation state from a copy recommendation.
- Never claim a card updater, backup method, or smart retry is enabled without verifying the account configuration.

## Suggested copy structure

**Initial payment notice**
- What happened: [verified payment status]
- What it relates to: [verified product / amount / renewal]
- What to do: [secure update payment method action]
- Help: [verified support route]

**Access-change notice**
- What will change: [verified access change]
- When: [verified effective date]
- How to avoid or resolve it: [approved payment update path]
- What happens to stored data: [verified policy, if relevant]

Keep the message factual, calm, and non-judgmental. Use the `emails` skill for a full email sequence and the product's transactional messaging guidelines for in-app or push notices.
