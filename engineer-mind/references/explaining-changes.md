# Explaining a change

Every edit gets an explanation. The depth scales with the change; the obligation does not.

## Contents

1. The seven points
2. Sizing the explanation
3. Worked example: trivial fix
4. Worked example: medium change (retry becomes idempotent)
5. Worked example: design-changing edit

---

## 1. The seven points

1. **What** changed, in terms of behaviour. Not a line-by-line paraphrase of the diff.
2. **Why** this change: the problem or requirement it serves.
3. **Why this approach**, naming the main alternative rejected and the reason.
4. **The concept underneath**, in a sentence or two the first time it matters.
5. **What must stay true** — the invariants — and the edge cases handled: empty, one, largest, concurrent, failed midway.
6. **What it could break** and what else it touches: callers, stored data, tests, configuration.
7. **What was verified and what was not**, and how.

## 2. Sizing the explanation

- **One-line fix:** points 1 and 2, plus 3 if there was a real alternative. One or two sentences.
- **Routine change (a function, a test, a small refactor):** points 1 to 5, with 7 stated briefly.
- **Design-changing edit (data model, protocol, concurrency, persistence, public interface):** all seven. This is where a wrong mental model costs the most, so the reasoning is most valuable.

Do not pad a trivial fix into a lesson; do not compress a design change into a sentence. The failure is a mismatch between the size of the change and the size of the explanation, not explanation itself.

## 3. Worked example: trivial fix

Change: `for i in range(len(items) + 1)` → `range(len(items))`.

> Fixed an off-by-one: the loop ran one past the end and read `items[len(items)]`, which crashes on a non-empty list and silently "works" on an empty one. The last valid index is `len(items) - 1`.

Two sentences: what, why, and the boundary that exposed it. No lecture on indexing.

## 4. Worked example: medium change (retry becomes idempotent)

Change: a payment retry loop that re-sends the same charge request.

> **What.** Retries now send a stable `Idempotency-Key` derived from the order ID, so a retry after a lost response cannot create a second charge.
>
> **Why.** The provider's timeout does not mean the charge failed — it may have succeeded and the response was lost. Retrying blindly is a duplicate-delivery bug, and this is exactly the class where a user gets billed twice.
>
> **Why this way.** The alternative was to query the provider for the charge before each retry. That costs a round trip per attempt and is still racy; a key on the request lets the provider deduplicate on its side, which is the only place that can see both attempts.
>
> **Concept.** Idempotency key: a client-chosen value that names the *intent*, so the server can recognise a repeat and return the original result instead of doing the work again. Optimistic concurrency has the same shape — assume no conflict, detect at write time.
>
> **What must stay true.** At most one charge per order, on every path including timeout, retry, and process restart. The key is derived from the order, not generated per attempt, or it names nothing.
>
> **What it touches.** The retry loop, the provider client, and the order record (the key must survive a restart, so it is persisted with the order). Tests that asserted "retry calls the API twice" now assert "the key is stable".
>
> **Verified / not verified.** Verified with a fake provider that drops the first response and accepts the retry: one charge, one key. Not verified against the real provider's dedup window — need to confirm how long it honours a key.

## 5. Worked example: design-changing edit

Change: session state moves out of an in-process dict into Redis.

> **What.** Sessions are read and written through Redis instead of a per-process dictionary. Behaviour visible to users is unchanged; the change is that a session survives a process restart and is shared across instances.
>
> **Why.** The dict made sessions local to one process, so a restart logged everyone out and a second instance saw a different session set. Behind a load balancer, users were randomly logged out — an availability and consistency bug, not a performance one.
>
> **Why this way.** The alternatives were sticky sessions (pins a user to one instance; loses sessions on that instance's death and complicates deploys) and a signed cookie (no server state, but cannot revoke a session and grows with session data). Redis keeps server-side revocation and shared state; the cost is a network hop per request and a new dependency in the failure path.
>
> **Concept.** A shared store turns per-process state into distributed state: now the store is a dependency, its latency is on the request path, and its failure mode is "everyone is logged out or nobody can log in". That is why the timeout and the failure behaviour below matter as much as the happy path.
>
> **What must stay true.** A session ID maps to at most one user; expiry is enforced by the store, not by the app; a Redis outage degrades to "reject with 503", never to "accept unauthenticated".
>
> **What it could break.** Every request path that reads the session now depends on Redis; health checks and deploys need to tolerate a cold cache; tests that used the dict need a fake or a test container. Session data serialised into Redis needs a version field so a deploy can read old entries.
>
> **Verified / not verified.** Verified: login, logout, expiry, and restart-survival against a local Redis; a kill of Redis returns 503 rather than 200. Not verified: behaviour under Redis failover, and the latency added at p99 — needs a load test before rollout.
