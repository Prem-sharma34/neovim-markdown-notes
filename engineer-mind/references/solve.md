# Solve and estimate

**When:** stuck on an approach, estimating sizes, or checking an algorithm.

## Do

1. **Name the principle.** Ask, "What kind of problem is this, in terms of the principle?" Start with these:
   - Duplicate delivery / idempotency: can the same operation arrive twice?
   - Ordering and races: which operations can overlap or arrive out of order?
   - Consistency versus availability: what must remain true during a partition?
   - Caching and invalidation: when does stored data become stale?
   - Resource limits: which memory, connections, or handles can run out?
   - State machines and illegal states: which transitions must be forbidden?
   - Boundary and off-by-one: what happens at empty, first, last, or maximum?
   - Complexity growth: how does work grow as input size increases?
   - Trust boundary and input validation: who controls each value?
   - Partial failure and retries: what happens when only part succeeds?
   Let the types recorded in the notes replace and extend this starter list.
2. **Reduce when stuck.** One move at a time: solve a smaller case by hand; find a known problem this is a special case of; work backward from the result; identify something that never changes (an invariant); or drop a constraint, solve, then add it back.
3. **Estimate first, with the arithmetic visible.** Write down a quantity — items, requests per second, bytes — multiply it through the system, and compare with a limit. Use these rough orders of magnitude, then check your own hardware:

   | Operation | Rough time |
   |---|---:|
   | CPU cache access | ~1 ns |
   | Main memory | ~100 ns |
   | SSD read | ~100 µs |
   | Round trip inside one data centre | ~0.5 ms |
   | Spinning-disk seek | ~10 ms |
   | Round trip between continents | ~100–150 ms |

   The useful point is the ratios — memory versus disk versus network — not exact numbers. Say which assumption dominates.
4. **Check correctness before running.** State each loop's invariant, preconditions and postconditions. Walk empty input, one item, the largest input, duplicates, and an error halfway through.
5. **Keep yourself honest.** Every few minutes: What exactly am I doing? Why? How does it help? If you cannot answer, change approach or say so.

## Check

You can explain the governing principle, the order of magnitude that matters, and why the invariant survives every path. The user can follow the arithmetic and see which assumption would change the answer.

## Trap

Treating a plausible estimate as a measurement, or one working example as proof for the boundary cases. Naming a library or pattern instead of the principle. Hiding the arithmetic and stating a conclusion.

## Worked example

Counting unique visitors: estimate the distinct IDs and the storage for the chosen representation; compare with available memory instead of choosing a structure by habit. State the rule: each ID contributes at most one count. Walk empty (zero), one ID (one), repeated copies (still one), two IDs (two). For an error halfway through, ask whether the result should be discarded or reported partial — that follows from the caller's contract, not from preference. The estimate and the invariant narrow the design before any implementation, and the user can see both.
