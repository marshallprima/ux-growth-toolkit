---
name: release-note
description: Creates, edits, and structures user-facing product release notes, app update descriptions, changelogs, and feature or bug-fix announcements. Use when the user asks to write release notes, explain what's new, document product changes, or adapt technical changes for customers.
---

# Release Note

Create release notes that accurately explain product changes in language users can understand. Do not turn internal engineering details into user-facing claims without checking their actual user impact.

## First, understand the release

Identify what is available:
- Product/app and target audience
- Release version or date, if relevant
- New features, improvements, fixes, removals, or known issues
- User impact and any action users need to take
- Supported channels and character limits
- Required language and tone

If details are missing, draft only what the supplied information supports and mark unresolved items for confirmation.

## Classify each change

- **New:** a capability users can now access.
- **Improved:** an existing capability works better or is easier to use.
- **Fixed:** a defect that affected users has been corrected.
- **Changed:** behavior, policy, availability, or workflow has changed.
- **Removed / deprecated:** something is no longer available or will be retired.
- **Known issue:** a limitation users should know about.

Do not describe an internal refactor as a user benefit unless a user-visible impact is confirmed.

## Writing principles

1. Lead with user impact, not internal implementation.
2. Be specific about what changed and where users will notice it.
3. Explain required user action, eligibility, rollout, or availability when relevant.
4. Avoid exaggerated claims such as "seamless", "revolutionary", or "best experience" unless substantiated.
5. Keep bug-fix notes understandable without exposing unnecessary technical detail.
6. Do not disclose security-sensitive implementation details.
7. Use consistent terminology and the product's established voice.
8. Use natural Bahasa Indonesia for Indonesian audiences; do not translate idioms literally.
9. Keep each item concise; use a longer explanation only when the change needs context.
10. Never invent a feature, fix, benefit, version number, or release date.

## Suggested formats

### App store update
- Short opening (optional)
- What's new
- Improvements and fixes
- Support/contact line (only if supplied or requested)

### In-product changelog
- Date or version
- Category label
- Change title
- One- or two-sentence user impact
- Optional action or deep link

### Detailed release notes
- Release summary
- New features
- Improvements
- Bug fixes
- Availability / rollout
- Known issues
- Required action

## Workflow

1. Extract each change from the supplied release brief, ticket, PR, or changelog.
2. Separate user-visible changes from internal-only changes.
3. Identify audience impact and any required action.
4. Flag ambiguity, contradictory details, or unsupported claims.
5. Draft in the requested channel and language.
6. Check accuracy, scannability, terminology, and tone.
7. Provide an open-questions list for facts that need product/engineering confirmation.

## Output

Default to a concise table:

| Change | User-facing release note | Confirmation needed |
|---|---|---|

For a final publishable version, provide the complete copy separately from internal notes. Never mix unverified internal assumptions into publishable copy.
