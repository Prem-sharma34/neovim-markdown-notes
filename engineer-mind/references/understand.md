# Understand code and systems

**When:** reading unfamiliar code, or the user asks how a system works.

## Do

1. **Start from something concrete.** A UI string, a log line, or a name the user recognises. Locate where it is produced or handled.
2. **Build outward.** Who calls this code, what does it call, where does its data come from and go? Follow inputs, outputs and state across the nearest boundaries.
3. **Trace one real request end to end.** Follow a single example through the entry point, the important transformations, persistence or external effects, and the response. Note branches and failure paths instead of reading every file.
4. **Map the four things.** Data layout, ownership (who creates, mutates, deletes each fact), invariants, and failure boundaries. These are what a change has to respect, and they are what the user needs to see.
5. **Separate confirmed from guessed.** Say which links you verified in the code or by running it, and which are inferred. Then predict before changing: what a small, specific change should do, and what it should not change.
6. **Summarise the path in a few sentences** and show the map, so the user can hold the system in mind. Correct a missing connection before proposing a change.

## Check

You can explain where the request enters, how data moves, where the effect occurs, which fact has which owner, and what the proposed change should affect. The user can follow the path from your explanation without reading the whole codebase.

## Trap

Reading everything before choosing a question. Trusting the first search hit as the right implementation. Describing control flow with no data and no owners. Moving on without stating what you learned.

## Worked example

To trace "save profile," start at the button label or its event handler. Follow the handler to the request, identify which fields are sent, then trace the server route through validation and the update operation. Check where the response returns and how the page displays success or failure. Look for another caller of the same route and tests that pin its behaviour. Show the user the map: the profile record is owned by the server, the display name is copied into a search index, and a failure after the write but before the index update leaves them inconsistent — that is the invariant the change must respect. Then predict what changing the display name will update and what it will leave untouched, and make the smallest change that fits the prediction.
