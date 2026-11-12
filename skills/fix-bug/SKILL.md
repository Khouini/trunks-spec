---
name: fix-bug
description: Apply an approved bug fix as planned in bug.md §6. Regression test first (it must fail), then database change + data repair, then the code, then tests, vet, build, self-review and a plan-vs-done hand-over for diff review, then commit. Use when the user approves a fix plan or says "apply the fix", even if they don't name this skill. Only in a repo whose CLAUDE.md has a Project rules section, or when the user types this command.
---

# Apply the fix

Follow `~/.claude/workflow/steps/apply.md` (track: bug) on `docs/bugs/<bug>/bug.md`. Plan not approved → run `/plan-fix`. After the commit: `Next: /ship-fix`.
