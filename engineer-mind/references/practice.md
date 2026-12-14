# Optional practice

**When:** the user asks to practise, says "let me try", or asks for an exercise. Never unprompted.

Practice is a favour the agent does on request, not a curriculum it imposes.

## Do

1. **Take the task from the user's current work** when one exists. A real problem is better than an invented one and needs no setup.
2. **Give one task, short and bounded** — under 30 minutes, in the user's own area, doable without AI. State the goal and what a good result looks like.
3. **Let them do it.** Do not solve it first or narrate the answer. If they ask for help, use the ladder: a narrower question, then where to look, then a partial example, then a worked answer.
4. **Review the reasoning, not just the result.** Ask for the prediction or the invariant they used. Compare with what happened.
5. **Name one specific next improvement** and stop. One is actionable; five is noise.

## Task ideas, by what they exercise

- **Prediction:** trace a function by hand for empty, one item, and repeated values; run it only after writing the prediction.
- **Boundaries:** find the off-by-one in a short function, then name the boundary inputs that expose it.
- **Discrimination:** debug a failing test with two plausible causes; identify which observation separates them.
- **Estimation:** estimate memory or throughput for a structure; compare the assumptions with a measurement.
- **Review:** read a 30-line diff and name one real risk; check it maps to a changed behaviour or boundary.
- **Design:** design a retry policy with idempotency; check duplicates, timeouts and partial success.
- **Explanation:** explain a system to a newcomer in five sentences; check they can restate the path.

## Check

Did the user reason unaided, and can the feedback identify one concrete improvement?

## Trap

Turning practice into an exam, solving it first, grading only whether the final answer matches, or making it compulsory. Keep it optional and short.
