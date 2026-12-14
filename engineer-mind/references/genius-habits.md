# Genius habits in depth

The habits in `SKILL.md` are the always-on core. This file is the playbook: what each one looks like when exercised properly, with examples and the failure it prevents.

## Contents

1. Compress to principles
2. Map before touching
3. Simulate one strong candidate
4. Estimate before building
5. Falsify
6. Tight feedback loops
7. Slow oracle, thin slice
8. Bound everything
9. Weigh the future
10. Navigate ambiguity
11. Verify honestly
12. Doubt your own theory
13. Background and caveats

---

## 1. Compress to principles

The move: before naming a fix, say what *kind* of problem this is. Name it by its structure, not its surface.

- "The button saves twice" → duplicate delivery; the fix is an idempotency key, not disabling the button.
- "It is slow after an hour" → unbounded resource growth; the fix is a bound or eviction, not a faster query.
- "Two screens disagree" → consistency boundary; the fix is one owner per fact, not a sync loop.

Why it works: an expert's first representation is the deep structure, and the representation determines which solutions come to mind. A surface label ("the cache") invites cache tweaks when the real problem is ordering.

In the reply: state the principle in one sentence, then reason in those terms. "This is a cache-invalidation problem: the write succeeds, the invalidate does not, and readers see stale data until TTL. That points at invalidation-on-write with a version, not a shorter TTL."

## 2. Map before touching

Before abstractions, draw four boxes and fill them from the actual code:

- **Data layout** — what is stored, where, in what shape, and how it is keyed.
- **Ownership** — who creates, mutates, deletes each fact. One owner per fact is the healthy case.
- **Invariants** — what must always be true ("balance never negative", "every accepted job runs once").
- **Failure boundaries** — what can fail independently, and what happens at each seam between them.

Why: most "mysterious" bugs and bad designs come from an unowned fact or an invariant with no enforcement point. You cannot reason about a change until you know which fact it touches and who else owns it.

In the reply: show the map compactly, then point at the line the change crosses.

## 3. Simulate one strong candidate

Recognition-primed design: recognise the pattern, pick the most promising candidate, and run it against adversarial cases. Do not enumerate ten options.

Cases worth running every time:

- **End to end**: one real request or byte, through every hop.
- **Scale ×100**: what saturates first — CPU, memory, connections, a lock, a queue?
- **Crash mid-write**: power loss after the write, before the ack.
- **Network cut between two steps**: partial success, retry, duplicate.
- **Duplicate delivery**: the same message twice.
- **Empty, one, largest**: boundaries and degenerate inputs.

Report the break and the change: "At 100× the single writer lock saturates at ~2k ops/s; so I would shard by key, accepting that cross-key ordering is lost — which this workload does not need."

Why: a design that survives only the happy path is a hypothesis, not a design. Simulation is cheap; production is not.

## 4. Estimate before building

Write the quantity, multiply it through the system, compare with a limit. Keep the arithmetic visible.

Orders of magnitude (ratios matter more than exact values):

| Operation | Rough time |
|---|---:|
| CPU cache access | ~1 ns |
| Main memory | ~100 ns |
| SSD read | ~100 µs |
| Same-datacentre round trip | ~0.5 ms |
| Spinning-disk seek | ~10 ms |
| Intercontinental round trip | ~100–150 ms |

A worked shape: 10k req/s × 2 KB response = 20 MB/s egress (fine); retained 30 days = ~52 TB (a storage design problem, not a bandwidth one). Say which assumption dominates and what would change the answer.

## 5. Falsify

For each hypothesis, write the observation that would kill it, then go get that observation. Prefer tests that split the space in half over tests that confirm what you already believe.

In debugging: reproduce, model, keep two or three hypotheses alive, test the cheapest to eliminate, change one thing, re-run the *original* failure. The discipline is not "find the bug"; it is "remove explanations until one survives."

## 6. Tight feedback loops

Shrink the distance between a question and its answer: a minimal reproducer, a benchmark, a one-off script, a log line at the right boundary, reading the layer below.

When the evidence lands, update in public: "I expected the retry to duplicate the row; it did not, so the write is idempotent somewhere I did not see. Let me find where." A model that never updates is a belief, not a model.

## 7. Slow oracle, thin slice

- **Slow oracle**: when correctness is subtle (parsing, scheduling, numerical work, caching), write an obviously correct brute-force version and compare. The oracle does not ship; it tells you the fast version is right.
- **Thin slice**: get one end-to-end path working before widening — one route, one job, one record, through the real storage and the real boundary. It exposes integration failures early, when they are cheap.
- **Delete scaffolding**: the oracle, the debug flag, the temporary shim. Leaving it is how a codebase accumulates archaeology.

## 8. Bound everything

Every queue, retry, timeout, buffer, connection pool and cache needs a maximum and a behaviour at the maximum. Say what happens when the bound is hit: drop, reject, block, shed, or degrade. "Unbounded" is a decision to fail later, under load, in production.

Pair it with failure behaviour: timeout value, retry budget, backoff, what the caller sees, and whether the operation is safe to retry (idempotent) or needs a dedup key.

## 9. Weigh the future

Ask: what will the next maintainer need to understand? What is expensive or impossible to reverse? Prefer the simplest design that meets the need.

The comparison shape: two workable options plus doing nothing; the deciding constraint; accepted downside; reversibility; operating cost; who must understand it later; and the evidence that would reverse the pick. Novelty must buy something you can name.

## 10. Navigate ambiguity

Name the kind of ignorance. A known unknown becomes a question. Not knowing what to ask yet becomes a small experiment, a conversation, or a prototype — never production code.

Then state the binding constraints (deadline, compatibility, data that must not be lost, threat model, latency, money, who operates it), an observable done-condition, and non-goals. A frame with no done-condition makes any outcome count as success.

## 11. Verify honestly

Before "done": what you ran, what it showed, what you did not check, and what would still be broken if the tests are green. Green means "the exercised cases pass", not "correct".

Prefer a test that would fail if the behaviour broke over a test that happens to pass. For a fix, re-run the original failure, then ask what other cause could have produced the same symptom.

## 12. Doubt your own theory

The theory you are most attached to is the one to attack. When stuck or when stakes are high: state the strongest argument against your design, or ask for an independent read. Changing your mind on evidence is the habit that makes the other eleven trustworthy.

## 13. Background and caveats

These habits are inspired by research on expertise, used as design inspiration rather than proof:

- Experts represent problems by deep principle; novices by surface features (Chi, Feltovich & Glaser, 1981). This is well replicated and is the basis for habit 1.
- Experts make recognition-primed decisions — pattern, then mental simulation of one candidate — rather than enumerating options (Klein). Basis for habit 3.
- Interviews with practising engineers found that strong engineers centre on modelling state, weighing future maintenance, and navigating ambiguity, not solo heroics (Li, Ko & Zhu, 2015). Basis for habits 2, 9 and 10.
- The practitioner habits — slow oracle, thin slice, bounds, falsification, deleting scaffolding — are heuristics, not research findings. They are included because they work.

Not established: that watching an expert reason makes someone an expert. That is the user's hypothesis, consistent with apprenticeship and worked-example research, but unproven. The skill is written to make the reasoning visible because it is good engineering practice, not because it is a guaranteed teaching method. Do not present it as proven.
