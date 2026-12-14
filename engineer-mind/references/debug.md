# Debug a failure

**When:** a behaviour is wrong, a test fails, or the cause is unknown. The hard rule: no fix before root-cause investigation.

## Do

1. **Reproduce.** Make the failure happen reliably, or shrink the circumstances until it does. For an intermittent failure, take more control of inputs and timing and instrument the boundaries; do not guess.
2. **Build a model, then list competing hypotheses.** Sketch how the system should behave. List two or three explanations. For each, give a prediction: "If X is the cause, changing Y will make Z happen." Test the cheapest to rule out first. Do not fall in love with the first idea.
3. **Change one thing.** Keep an audit trail. Check the assumption that feels beneath you. Look at the state the machine is actually in before generating another theory.
4. **Shrink the search space.** Halve the input, the version range, or the components. Prefer a test that eliminates half the possibilities over one that confirms what you already believe.
5. **Re-run the original failure** after the fix, then ask what other hypothesis would have produced the same result. Name the class of mistake and add a test or guard that makes the class harder.
6. **Get a fresh view** from outside your theory. Ask for the bad news before and during the investigation.

## Check

The original failure is gone, not just the symptom you were watching. No new bug was left behind by the experiment. Your notes could be handed to someone else: failure, hypothesis, prediction, one change, result. You can say which class of mistake this was.

## Trap

Theorising without looking. Changing several variables and not knowing which mattered. Fixing the symptom because it is visible. Leaving an experimental change in place. Calling it "environmental" after a shallow search. Not logging the input that triggers the failure. Blaming the operator instead of the design that left them the ambiguity.

## Worked example

Users are intermittently logged out while browsing. Model the expected path: a valid session stays valid across ordinary requests. Keep three hypotheses open: the session expires earlier than intended; a request omits the session cookie; two refreshes race and one invalidates the other's token. Narrate the discriminator to the user: comparing existing request timestamps with session-expiry records is cheapest and splits the space. If expiry aligns with logout, inspect the configured lifetime; if not, check whether the cookie arrived. Change one input at a time, report what each observation did to your belief, and only reproduce the race once the cheap checks fail to distinguish the causes. End with the class — a lifetime misconfiguration, a cookie-scope bug, or a token-rotation race — and the guard that makes it visible sooner.
