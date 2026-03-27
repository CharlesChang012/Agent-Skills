# gmail-morning-digest

Fetches the last 24 hours of Gmail every morning, filters out ads and noise, categorises what's left, and surfaces anything that needs your attention — all in a compact digest you can read in under a minute.

Fully customisable — edit the User Profile section in `SKILL.md` to match your own role and priorities before installing.

---

## What it produces

```
📬 Morning Digest — Friday, March 27

🔴 ACTION REQUIRED (1)
• [Banking] Chase — Payment due in 3 days ← minimum payment due Apr 1

📂 BANKING & FINANCE (2)
• Chase — Payment due in 3 days — credit card statement ready, min due $85
• Fidelity — Monthly statement available — Mar 2026 account summary ready

📂 VEHICLE (1)
• State DMV — Registration renewal — plate renewal due Apr 15, $120 fee

📂 JOB HUNT (1)
• Recruiter @ Stripe — Senior SWE role — 12-month contract, remote-friendly

────────────────────────────────────────
Total: 5 emails • Suppressed: 23 noise emails
```

---

## Categories

Banking & Finance, Vehicle, Job Hunt, Travel, Shopping, Tech / Engineering, Other.
Empty categories are hidden. Action-required items appear at the top and again in their category.

## What gets suppressed

Clothing shop newsletters, coupon/promo emails, `CATEGORY_PROMOTIONS` / `CATEGORY_SOCIAL` Gmail labels, and any email that is itself a digest or summary of other emails.

---

## Install

Copy this folder into your project's `.claude/skills/` directory:

```bash
cp -r path/to/Agent-Skills/gmail-morning-digest <your-project>/.claude/skills/
```

The Gmail MCP connector must be connected in Cowork for the skill to access your inbox.

---

## Use

**On demand** — just say:

```
/gmail-morning-digest
```

or: *"what's in my inbox"*, *"morning email briefing"*, *"triage my emails"*

**Automatically** — if you set up the daily schedule (see below), it runs every morning at 9am without you having to ask.

---

## Schedule (daily, your preferred time)

To set up an automatic daily run at your preferred time, use:

```
/schedule
```

and describe: *"Run gmail-morning-digest every morning at 9am"* — replacing 9am with your preferred local time. The schedule uses your system timezone automatically.

---

## Remove

```bash
rm -rf <your-project>/.claude/skills/gmail-morning-digest
```

Then delete the scheduled task from Cowork's task manager if you set one up.
