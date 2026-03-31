---
name: write-tests
description: Add or update focused automated tests for existing or new behavior. Use when the task is to create regression coverage, strengthen confidence around risky logic, or verify a bug fix or feature with targeted tests.
allowed-tools: [Read, Write, Edit, Grep, Glob, Bash, git]
---

# Write Tests

Use this skill to add or improve automated test coverage.

---

## Rules

- Prefer the smallest test surface that proves the intended behavior
- Test behavior and contract, not incidental implementation details
- Follow existing test style, helpers, and fixture patterns
- Prefer regression tests for bugs and high-signal coverage for new features
- Run the new or updated tests whenever feasible

---

## Step 1 — Identify the Behavior to Prove

Establish:

- The exact behavior under test
- Why it is risky or important
- The closest existing test file or suite
- Whether the test should be unit, integration, or end-to-end

Choose the cheapest test level that still gives confidence.

---

## Step 2 — Inspect Existing Test Patterns

Read the nearest relevant tests and helpers first.

Map:

- Test framework and conventions
- Setup and teardown patterns
- Existing factories, mocks, or fixtures
- How failures are normally asserted

---

## Step 3 — Add or Update Tests

When writing tests:

- Cover the intended success path
- Add edge-case coverage when the bug or feature depends on it
- Keep each test focused on one behavior
- Avoid duplicating broad setup if existing helpers already solve it

---

## Step 4 — Run the Smallest Relevant Suite

Prefer:

```bash
<single test file or targeted test selector>
```

Then widen only if the change affects shared behavior.

---

## Output

Return:

- Behavior covered
- Test files changed
- Test command run
- Remaining gaps, if any

---

## Done Criteria

The testing task is complete only when:

- The behavior under test was defined
- Existing test patterns were inspected
- New or updated tests were added
- Validation was attempted when feasible
