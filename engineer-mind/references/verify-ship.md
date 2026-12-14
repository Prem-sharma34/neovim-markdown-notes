# Verify, review, ship, observe

**When:** before calling work done, reviewing someone else's work, or releasing and watching a change.

## Do

1. **Test what must stay true.** Turn the success criterion into a test that can fail. Cover error handling, configuration, boundaries, empty input, partial failure, repeated delivery, and order. Before changing unfamiliar code, pin its current behaviour so an unintended change becomes visible. A green suite is evidence about the cases you exercised, not proof of absence.
2. **Review for design first**, then behaviour, complexity, tests, names and comments. Read every line you are responsible for. Say what you did not review. Get an expert for security, privacy or compatibility where you are not one. Critique the work, not the person; make praise specific to the engineering.
3. **Treat security as a property of the design.** Ask what you are building, what can go wrong, what you will do, and whether it was enough. Use fail-safe defaults, least privilege, complete mediation, economy of mechanism, and open design. Decide which classes of mistake must be impossible by construction. Do not log secrets while trying to log inputs.
4. **Ship small, with a way back and a signal.** Define the healthy signals before release. Know the blast radius. Be deliberate about what behaviour becomes observable: with enough users, an accident becomes a contract.
5. **Observe after release.** Look at a specific failing request, not only a dashboard average; watch a tail; keep logs that contain the inputs which explain a failure; trace across boundaries when one log cannot hold the story. Compare what happened with the goal and non-goals. Revise the decision record and remove the abstraction that new evidence has shown to be wrong.
6. **Report verification honestly.** Say what you ran, what it showed, and what you did not check. "Tests pass" without the list of cases is a claim, not evidence.

## Check

A test would fail if the behaviour broke. A rollback exists. The signal was actually observed after shipping. A reviewer can state what they covered and what they did not. The postmortem names a repair without inventing a single villain.

## Trap

Happy-path-only tests. Coverage as a target. Treating green as proof. A style-only review or a rubber stamp. A security checklist instead of a threat model. Shipping a large release you cannot attribute. Declaring success at deploy time. A postmortem that assigns training and a policy but changes no design.

## Worked example

A change adds caching to a profile endpoint. Define the promised behaviour first: after a successful profile update, later reads follow the product's freshness contract. Review the cache key, the invalidation path, and the failure behaviour; test a repeated read, an update, and a partial failure. Release to a limited group with a rollback path and a signal for stale responses. After release, inspect affected requests rather than relying on an average. The reply states what was checked, what remains unknown, and what would force a design change — so the user can see both the evidence and its limit.
