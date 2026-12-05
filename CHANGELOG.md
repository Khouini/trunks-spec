# Changelog

What changed, newest first. Versions: a new step, track or rule that changes how you work adds to the middle number; a small fix adds to the last.

## 0.8.2 (2026-12-05)

### Added
- `install.ps1`: installs the kit on Windows with folder links, no admin rights and no Python. `-Uninstall` removes only what it added.

## 0.8.1 (2026-12-01)

### Changed
- `CLAUDE.md` "Saving to git": the check before each commit also reads each staged file's diff, so only your own lines go in.

## 0.8.0 (2026-12-01)

### Added
- `CLAUDE.md` "How Claude asks": a whole area removed goes whole, with no question per part; choices are offered in the user's terms, not the code's.

### Changed
- `CLAUDE.md` "Saving to git": right before each commit, compare the staged files with your list.

## 0.7.0 (2026-11-18)

### Added
- `CLAUDE.md` "How Claude talks": every claim shows numbers, a proof, a certainty in % and one reason; under 100% says what would raise it.

## 0.6.3 (2026-11-18)

### Changed
- `CLAUDE.md` "How Claude asks": a value the client didn't give (an age, a limit) is an assumption; Claude's pick keeps the client's word.

## 0.6.2 (2026-11-17)

### Changed
- `steps/ship.md`: client messages name the screen path and label, never internal names; ask whether a setting is already set before telling the client to set it.

## 0.6.1 (2026-11-16)

### Changed
- `steps/intake.md`: copy the whole template, also the sections filled later (a missing section made later edits fail silently).

## 0.6.0 (2026-11-16)

### Added
- `steps/decide.md`: a "Money" question (safest for the client, both layers, an alert for every state we cannot follow); an outside status maps to the state reached; a mapping of errors reads every place that makes one.
- `steps/apply.md`: read the diff of each scripted edit; a new program starts once with its real start checks; user-facing texts match the plan's contract.

### Changed
- `steps/plan.md`: each function names its callers; tests list every existing test the change breaks; a key store change shows keys, fields and size.
- `steps/understand.md`: TO ASK covers who gets a new email or alert; an optional rule offers "none".
- `CLAUDE.md` "Plain words": a status by its name, not its number.

## 0.5.1 (2026-11-16)

### Changed
- `steps/intake.md` "Folder name": the item lives in the repo that holds the code it changes.
- `steps/understand.md` "Small feature": each rule is run on every sample of real data before it is proposed.

## 0.5.0 (2026-11-13)

### Added
- `CLAUDE.md` "How Claude talks": every reply starts with `[trunks-spec]`. A reply without it shows the rules are not loaded.
- `CLAUDE.md` "How Claude writes code": before the first line of code, one line per principle says how it applies to this plan.

## 0.4.1 (2026-11-12)

No rule said twice. Each rule has one home; the other places point to it.

### Changed
- Tracks: only `WORKFLOW.md` §1. `CLAUDE.md` keeps one line.
- "Never change existing tests", "same fix fails twice", "one slice at a time": only in `CLAUDE.md`.
- Database rules: only `database.md`. `code-reviewer`, `/final-review`, `plan.md` and `apply.md` point to it; `/final-review` no longer re-checks what `code-reviewer` checked.
- Small-feature requirements: the steps of `/write-requirements`, shorter.
- `/plan-fix` and `/fix-bug`: only what is special to a bug.
- Deployment checklist: only `ship.md` step 4. The item templates point to it.
- Moving an item: only `intake.md`. `WORKFLOW.md` keeps one line.

### Added
- `coding.md`: each principle starts with its full name and its rule in one line.
- `CLAUDE.md` "The kit holds no project": a kit change uses only the fake orders app, and `check.sh` passes before every kit commit.

## 0.4.0 (2026-11-12)

### Added
- `workflow/coding.md`: the coding guide. Each principle's check and trap, what to do when two disagree, and how to refactor (commit 1 moves only, commit 2 removes the repeats).

### Changed
- `CLAUDE.md` "How Claude writes code" names the 5 principles. New: one job per function and file (SRP), each layer its own concern (SoC).
- `code-reviewer` point 2 blocks a file that does several jobs and a rule in the wrong layer.
- Plan and slice template: the Files table gives each file its one job.

## 0.3.1 (2026-11-11)

### Changed
- `/build-slice` step 0: check each open issue in `progress.md` against what exists now before planning.

## 0.3.0 (2026-11-11)

Less to read, fewer stops.

### Changed
- `CLAUDE.md` keeps only what is needed every time (118 → 54 lines). Tracks and phases live in `WORKFLOW.md` only.
- Templates are one line per field: bug, change, small feature and slice (497 → 194 lines). Section numbers are the same.
- 4 client-email commands become 2: `/read-client-emails` (clean copy + analysis), `/email-client` (questions or validation).
- A mechanical change with nothing to decide has one stop, at the diff.
- `learn.md`: one line per note. An applied note changes a line, it doesn't add one.
- Saving to git: list the files first, stage only your own. Saying a doc lacks something: name the pages read.

### Removed
- The status table in `WORKFLOW.md`: each item's `Next:` line says the next step.

## 0.2.1 (2026-11-11)

### Changed
- How Claude talks: every reply is `Done` / `Not done` / `Question`, in plain words (Simplified Technical English: one idea per sentence, 15 words or fewer, a tiny example for each technical word).

## 0.2.0 (2026-11-09)

Simpler code, shorter docs, less talk.

### Added
- "How Claude writes code": least code, only what is needed now, every changed line traces to the request.
- A size line in every plan: `+40/-5, 2 files. Simpler option rejected: …`. `code-reviewer` blocks complexity with no reason.
- A clean-up after tests pass, only in the code the item touched.
- Stop check: a hook that tells Claude when tests fail. Each project turns it on with its own test command.
- Self-tests: `tests/hook.sh` (run by `check.sh`) and `tests/work.sh` (real Claude runs).

### Changed
- Plans are short: signatures, files and tests. Exact code only for database changes, permission checks and public contracts. The rest is reviewed in the real diff.
- A decide stop with nothing to decide is skipped.
- The hand-over is 5 lines or fewer.

## 0.1.0 (2026-11-09)

First public version.

### Added
- Tracks for questions, trivial fixes, bugs, changes, small and big features, with approvals before any code.
- `/work`, `/next` and `/work status`, plus a command for each phase.
- `code-reviewer` and `test-engineer` helpers.
- Project rules: each project keeps its facts in its own `CLAUDE.md`.
- Learn step: Claude notes its remarks in `learn.md` during the work and proposes them at the end. Nothing is added without your yes.
- Packs for one technology. First one: SQL Server.
- `install.sh` and `check.sh`.
