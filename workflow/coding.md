# Coding guide

`CLAUDE.md` "How Claude writes code" gives an example for each principle. This page gives each one's name and rule, how to check it, its trap, what to do when two disagree, and how to refactor.

**The idea:** people read code far more often than they write it. Each principle makes one thing easy: find a rule, change it, or delete it.

## The 5 principles
- **YAGNI (You Aren't Gonna Need It): only what is needed now.** Check: does a caller or the request use it now? No → it goes. Trap: dropping a check the request needs because it looks "extra".
- **KISS (Keep It Simple): the plainest form that works.** Check: can you say what it does in one sentence? Trap: short but cryptic code. Fewer lines, yes. Tricks, no.
- **DRY (Don't Repeat Yourself): one rule, one place.** Check: this rule changes tomorrow. How many places change? More than one → merge them. Trap: merging code that only looks alike. "Max 10 items per order" and "max 10 orders per page" share a number, not a rule.
- **SRP (Single Responsibility Principle): one job each.** Check: can you name it without "and"? `readOrderAndSendMail` does 2 jobs. Trap: one file per function. A job is code that changes together. New files take the names of the reference code's files (Project rules).
- **SoC (Separation of Concerns): each layer its own concern.** Check: the price rule changes. Do you open only the module that owns prices? Trap: a rule in the entry point "because it is quicker". More files, deploys or fields are the cost of the right place, never a reason.

## When two disagree
- **DRY vs KISS:** merge only the same rule. A shared helper with 3 flags is worse than 2 plain copies.
- **DRY vs YAGNI:** no shared home for one user. The second user moves the code there.
- **SRP vs YAGNI:** a split by job is not an abstraction. It moves code and adds no interface.
- **SoC vs fewer lines:** the right layer wins, even with more files.

## Refactoring
A refactor changes the shape of the code, never what it does. Bigger than the clean-up of touched code → its own item (a Change, `refactor` commits).
1. The tests pass before you start.
2. **Commit 1, move only.** Change nothing. Prove it: every old line is in a new file. Existing tests move with their code, their content unchanged.
3. **Commit 2, remove the repeats** seen while moving: two copies of one helper, the same check twice. Tests unchanged and passing.
4. Each commit is a mechanical change: one stop, at its diff.
5. Docs that name a moved file change in the same commit.

Example: `checkout` (600 lines) → 5 files, every line kept, the same 40 test runs pass. Then commit 2: `trim()` exists in `checkout` and `orders` → one copy in the shared module.
