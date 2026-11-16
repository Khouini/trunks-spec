# Step: understand (what is really asked) ⛔

No fix and no design here. The output is an understanding I approve.

**Questions first** (Change, Small feature, Big feature): ask before you write any story, rule or example, and write them only from my answers. Rounds of 3 questions or fewer, each with 2-3 options and your pick (`CLAUDE.md`, "How Claude asks"). Example: "1. Order 501 is cancelled: is its child item 503 cancelled too? a) yes b) no, it stays active. My pick: a." **Business solution, then client validation** (Change, Small feature, Big feature), after the requirements and before any design or code:
1. **Business solution:** 2-3 options in plain business words: what the user sees and does, no code words (no table, endpoint, function). One example each, today → after. Your pick with a one-line why. Example: "a) Shop staff pick who gets the order emails on the settings screen. b) Shops send us the lists and we set them. My pick: a (no wait for us)." **STOP** until I choose. Record the options and my choice in the item doc.
2. **Client validation:** required for both features, and for a change the client will notice. `/email-client` drafts one email with the requirements and the chosen business solution. Status "Validation". **No design and no code until the client's answer is recorded.** Only I can skip it; the doc then says "No client validation: <my reason>, <date>".

Bug: ask only when the report doesn't say the expected result ("order 501 shows €0" needs no question). Trivial and Question: none.

| Track | How | Writes | Gate |
|---|---|---|---|
| Bug | `/investigate-bug` (call path, hypotheses, evidence, root cause) | `bug.md` §2-§3 | I confirm the cause |
| Change | "Change" below, then `~/.claude/workflow/steps/impact.md` | `change.md` §1-§2 | I confirm the scope |
| Small feature | "Small feature" below | `feature.md` §2 | I approve the requirements |
| Big feature | `/read-client-emails`, `/email-client` (optional questions), `/write-requirements`, `/email-client` (validation) | `01`, `01b`, `02`, `03` | I approve, the client answers and confirms |

## Change: current vs wanted
0. **Questions first** (above): one round on the wanted behavior.
1. **Trace today's behavior** from the entry point to the data, with `file:line` (Project rules: Trace path). For logic in the database, read its **latest version** (Project rules: Database).
2. **Write §1:**
   - **Current behavior**: what the system does today, in plain words, with `file:line` and one concrete example.
   - **Wanted behavior**: the request in testable terms.
   - **Before / after examples**: normal, edge, failure. Input → today → after the change. Realistic fake data (Project rules: Example data). These become the tests. One table, no extra "in detail" text.
   - **TO ASK**: every point of the wanted behavior the request doesn't say (who it applies to, who gets a new email or alert, edge cases, what stays the same, what the user sees). Not written as a fact: a numbered question with your answer (`CLAUDE.md`, "How Claude asks").
3. **Check `docs/decisions/`** and the project's module docs: is today's behavior a recorded decision? Say so; changing it may need an ADR update.
4. **Right track?** Today's behavior is not what was designed or documented → bug. It needs something new from Project rules: Words for size, or a screen → feature. Then `~/.claude/workflow/steps/intake.md`, "Moving an item".
5. Run `~/.claude/workflow/steps/impact.md` (change depth) into §2.
5b. **Business solution, then client validation** (above), after my OK on the scope, if the client will notice the change.
6. Status "Scope". **STOP**: in chat, the TO ASK questions and one line asking me to confirm the examples. Wait for my answers. After my OK: status "Scoped", `Next:` decide.
   **Docs-only change** (no code, no database change, no contract change): write §3 (options, recommendation, decisions) in the same pass and stop **once** for scope and solution together. Its plan (§4) holds new docs in full in the item's `draft/` folder and edits as current → new; apply copies them and deletes `draft/`.

## Small feature: light requirements
First the questions ("Questions first" above), until I have answered every point the request leaves open. Then in `feature.md` §2, with the steps of `~/.claude/skills/write-requirements/SKILL.md`, shorter: no priorities, one or two acceptance criteria per story, non-functional needs only if relevant. The examples become the tests: run each rule on every sample of real data you have before you propose it (a fallback that looks safe on order 501 can be wrong on order 502). Every rule, story or out-of-scope line the request doesn't state is a numbered question with your answer; an optional rule (a standard's "should") also offers "none", with its cost.
1. **Business solution, then client validation** (above): both required, recorded in §2.
2. **Right track?** More than one slice of work (several stories, ~10+ files) → big feature (`~/.claude/workflow/steps/intake.md`, "Moving an item").
3. Status "Requirements". **STOP**: in chat, the questions and one line asking me to approve. Wait for my answers. After my approval (and the client's, if needed): status "Scoped", `Next:` impact + decide.

Assumptions and open questions: only if there are some.
