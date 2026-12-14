# Frame an unclear problem

**When:** the request is vague, novel, solution-shaped, or the unknowns dominate. For a familiar problem, act; this is the slow path for novelty.

## Do

1. **Restate it as an observable discrepancy or outcome.** "Export times out for some customers" becomes "customers above N rows cannot finish inside the latency budget." A request naming a solution ("rewrite it in Rust") is a request to solve something else first; name that something else.
2. **Split facts from hypotheses, out loud.** A stack trace or a measurement is a fact; "the cache is corrupted" is a hypothesis until tested. Say what would falsify each guess. The user learns the most from watching you make this distinction.
3. **Name the kind of ignorance.** A known unknown is a question and is tractable. Not knowing what to ask yet needs a small experiment, a user conversation, or a prototype — not production code.
4. **List the constraints that actually bind:** deadline, compatibility, data that must not be lost, threat model, latency, money, who operates it, what is forbidden.
5. **Write a done-condition an outsider could observe** without asking the author, and non-goals: plausible goals you explicitly refuse.
6. **Name the decision you are not yet entitled to make**, and what evidence would settle it.
7. **Find the existing theory before replacing it.** Read the history, ask who can explain why the system is this way. A structure you do not understand is not automatically debris.
8. **Include "do nothing"** as an option with its cost.

## Check

A reviewer can attack the frame. Success is observable. You can say what would surprise you. You have not started with a task list.

## Trap

Framing by solution or tool. Jumping to implementation. A frame with no done-condition, so any outcome counts as success. Running a full waterfall on a novel problem. Analysis that never produces a question or an experiment.

## Worked example

The user says "we should rewrite the cache layer." That is a proposed solution, so the reply reframes it: profile pages show an old display name after an update. Treat the report as a fact and "the cache is stale" as a hypothesis. Define success as showing the new name after an update within the product's stated behaviour. Check compatibility, correctness, and acceptable delay. Compare changing invalidation, shortening freshness, and doing nothing, with costs. Find the existing design rationale, then say which measurement would distinguish a bad invalidation path from a TTL that is simply too long. The user should be able to see why "rewrite" was not yet a problem statement.
