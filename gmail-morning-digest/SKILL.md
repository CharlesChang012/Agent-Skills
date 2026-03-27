---
name: gmail-morning-digest
description: >
  Runs every morning to fetch, filter, and triage the past 24 hours of Gmail into a clean digest.
  Categorises emails (Banking, Vehicle, JobHunt, Travel, Shopping, Tech, Other), surfaces action-required
  items first, and suppresses ads, promotions, clothing newsletters, and recursive email summaries.
  Use whenever the user asks for a morning email briefing, inbox summary, email triage, or "what's in my inbox".
  Also trigger automatically on the scheduled daily run.
allowed-tools: [gmail_search_messages, gmail_read_message, gmail_read_thread, gmail_list_labels]
---

# Gmail Morning Digest

Produces a concise daily email briefing. The goal is signal over noise: surface what actually needs
attention, suppress everything that doesn't.

---

## User Profile

Customise this section to match your own priorities before installing the skill.

- **Role:** `<your role — e.g. software engineer, student, freelancer>`
- **High-priority signals:** `<what matters most — e.g. bank statements, payment-due notices, vehicle maintenance, interview invitations>`
- **Low-priority / suppress:** Ads, promotional blasts, clothing shop newsletters, coupon emails,
  and any email that is itself a digest or summary of other emails (recursive summaries add no value)

---

## Step 1 — Fetch Yesterday's Emails

Search for emails received in the last 24 hours:

```
query: "newer_than:1d"
```

Use `gmail_search_messages`. If the result set is large (>50), also run a focused search for
high-priority senders in parallel:

```
query: "newer_than:1d (bank OR payment OR statement OR invoice OR chase OR \"bank of america\" OR bofa OR \"wells fargo\" OR citi OR citibank OR \"capital one\" OR \"us bank\" OR usbank OR pnc OR truist OR ally OR usaa OR \"navy federal\" OR \"td bank\" OR amex OR \"american express\" OR discover OR visa OR mastercard OR fidelity OR schwab OR vanguard OR paypal OR venmo OR zelle OR vehicle OR dmv OR insurance)"
```

---

## Step 2 — Filter Out Noise

Before reading any email in detail, discard based on subject/sender heuristics:

**Discard if any of the following are true:**
- Sender domain or subject contains: `unsubscribe`, `noreply@`, clothing brands (Zara, H&M, Gap, Shein,
  ASOS, Nike, Adidas, etc.), or generic retail promo keywords (`% off`, `sale ends`, `limited time`,
  `shop now`, `coupon`, `promo code`)
- Subject matches a digest/summary pattern: `daily digest`, `weekly roundup`, `your summary`, `top stories`,
  `newsletter`, `morning brief` from a third-party sender (i.e. not this skill itself)
- Gmail label is `CATEGORY_PROMOTIONS` or `CATEGORY_SOCIAL`

Emails surviving this filter proceed to Step 3. Do not read the body of discarded emails — skip entirely.

---

## Step 3 — Categorise

For each surviving email, read enough of the content (subject + first ~200 chars of body) to assign
exactly one category. Prefer the first matching category:

| Category | Signals |
|---|---|
| **Banking & Finance** | bank, payment due, statement ready, transaction alert, wire, ACH, credit card, account balance, invoice |
| **Vehicle** | car, auto, DMV, registration, insurance renewal, recall, service due, oil change, EV charging |
| **Job Hunt** | recruiter, application, interview, offer, LinkedIn, referral, job posting, hiring |
| **Travel** | flight, hotel, booking confirmation, itinerary, Airbnb, Uber, Lyft, train, passport |
| **Shopping** | order confirmation, shipped, delivery, tracking, Amazon, package |
| **Tech / Engineering** | GitHub, Jira, PagerDuty, CI/CD, deployment, pull request, code review, AWS, GCP, Azure |
| **Other** | anything that doesn't fit above |

---

## Step 4 — Flag Action-Required Items

An email is **action-required** if it contains any of:
- Payment due date within 7 days
- Account alert or security notice
- Vehicle recall or safety notice
- Interview invitation or offer requiring response
- A direct question or explicit request addressed to you
- Anything with subject urgency words: `action required`, `urgent`, `deadline`, `expires`, `overdue`

Mark these with 🔴 in the output.

---

## Step 5 — Render the Digest

ALWAYS use this exact output structure. Keep it tight — one line per email unless the action-required
context demands a second line.

```
📬 Morning Digest — <Weekday, Month DD>
────────────────────────────────────────

🔴 ACTION REQUIRED (<N>)
• [Category] Sender — Subject ← one-line reason action is needed
...

📂 BANKING & FINANCE (<N>)
• Sender — Subject — one-line summary

📂 VEHICLE (<N>)
• ...

📂 JOB HUNT (<N>)
• ...

📂 TRAVEL (<N>)
• ...

📂 SHOPPING (<N>)
• ...

📂 TECH / ENGINEERING (<N>)
• ...

📂 OTHER (<N>)
• ...

────────────────────────────────────────
Total: <N> emails • Suppressed: <N> noise emails
```

**Rules:**
- Omit any category section that has zero emails — don't show empty headers
- Action-required emails also appear under their category section (they appear twice: once under 🔴, once under their category)
- Summaries must be ≤ 12 words — strip marketing language, state the fact
- If zero emails survived filtering, say: "📬 No emails worth your attention since yesterday."
- Never include unsubscribe links, tracking pixels references, or ad copy in the output

---

## Tone & Length

The digest is a tool, not a report. No preamble, no "Here is your morning digest:", no closing remarks.
Start directly with the `📬 Morning Digest —` header. End after the totals line.
