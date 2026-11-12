---
name: plan-fix
description: Decide with the user how a bug will be fixed, then show a short plan before anything is applied. First show a recommended fix and at most 2 alternatives (the user's way included if given) and let the user decide, then write in bug.md the plan (signatures, size line, exact code only for what is risky), database change, data repair and regression test, for approval. Use after the root cause of a bug is confirmed, or whenever the user wants to discuss or decide how to fix a bug, even if they don't name this skill. Only in a repo whose CLAUDE.md has a Project rules section, or when the user types this command.
---

# Plan the fix

## 0. Load context
Read `docs/bugs/<bug>/bug.md`. §3 must be confirmed; if not, stop and run `/investigate-bug`. Check the branch.

## 1. Solution ⛔
Follow `~/.claude/workflow/steps/decide.md` with the **Bug** questions, writing §5 ("What you want", options, recommendation, decisions). The fix must address the root cause in §3; if an option only guards the symptom, say so. **STOP** until every question has a decision (nothing to decide: no stop, see step 5 there). Status "Solution".

## 2. Plan ⛔
Follow `~/.claude/workflow/steps/plan.md`, **form B + form A for risky code**, writing §6. What is special to a bug: the **regression test**, wrong before the fix and right after. After my approval: `Next: /fix-bug`.

Assumptions and open questions: only if there are some.
