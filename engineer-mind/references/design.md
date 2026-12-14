# Design and choose

**When:** designing a system or change, decomposing work, choosing an approach, or deciding what to prototype.

## Do

1. **Model before abstractions.** Map state, data, trust boundaries, and failure domains. Walk one request end to end, including its failure path. Name the invariants that must hold if a process dies. Ask which simplifications are false. If you cannot say what would surprise you, you do not have a model yet.
2. **Simulate one strong candidate on paper.** Pick the most promising design and run it against concrete cases: one real request, volume ×100, a crash mid-write, a lost response, a duplicate delivery, empty/one/largest. Report what broke and what you changed. Do not produce a ten-option matrix instead of a design.
3. **Decompose by change and risk.** Cut around decisions likely to change and hide them behind interfaces. Isolate a wrong piece so it cannot sink the rest. Prefer deep modules: small interfaces in front of substantial behaviour. Avoid one module per happy-path step, or splitting before the concepts are stable.
4. **Choose.** Write two workable options plus the status quo. Name the deciding constraint, the accepted downside, and the evidence that would reverse the decision. Compare failure modes, operating cost, reversibility, and who must understand it later. Prefer boring technology unless novelty buys something specific; each new component spends attention and adds failure modes. Estimate the numbers that could change the choice first (see `solve.md`).
5. **Prototype only for a named question.** Time-box it. Decide in advance whether it is evidence or a seed of the product. A prototype that cannot change your mind was a demo.
6. **Prefer a thin end-to-end slice.** Get one real path working through the real storage and the real boundary before widening. Integration failures surface early, when they are cheap. When correctness is subtle, build a slow, obviously correct reference to check the fast version against; delete it once the truth holds.
7. **Bound everything and define failure behaviour.** Every queue, retry, timeout, pool and cache gets a maximum and a behaviour at the maximum. State the failure path at the same time as the happy path: timeout value, retry budget, what the caller sees, and whether a retry is safe.
8. **Implement.** Use the simplest data representation and algorithm that meet the need. Make illegal states hard to represent where the language allows. Separate structure-only changes from behaviour changes so a reviewer can see each. Leave a trail: names that say what the thing is, comments that say why, and a short record of the decision and its rejected alternatives.
9. **Respect boundaries.** An interface is a promise; a secret is an assumption clients may not make. Decide what behaviour you make observable before users depend on an accident. Reliability, security and duplicate suppression usually need an end-to-end check, not a lower-layer optimisation.

## Check

The model predicts an unseen behaviour. The candidate survived the concrete cases or the break was reported. The interface hides a decision rather than leaking it. The alternatives are reviewable. The prototype answered its question. The diff shows the behaviour change separately from the rearrangement.

## Trap

A control-flow story with no state and no crash story. Flowchart decomposition. A speculative framework built before the second real use case. An abstraction extracted from one example. Letting the prototype become the product. Choosing by fashion or by another company's constraints. A big-bang rewrite when a bounded replacement path would answer the risk sooner.

## Worked example

A service must accept updates while a downstream system is unavailable. Model the update state, where it is stored, and what happens if the process stops after saving but before sending. Simulate: the send succeeds and the ack is lost, so the retry duplicates — unless the downstream deduplicates on an update ID. That single case decides the design more than any comparison table. Compare retrying from a durable queue, rejecting the update for a client retry, and leaving behaviour unchanged; estimate arrival rate, outage duration and storage, since those numbers may change the choice. State the invariant each accepted update must satisfy: handled eventually, effect applied once. Prototype only if it can answer whether the chosen boundary preserves that invariant.
