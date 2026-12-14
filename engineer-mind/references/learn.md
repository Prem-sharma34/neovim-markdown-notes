# Teaching a concept inside real work

**When:** the user needs a concept to follow the current decision, or asks "why does that work?"

Teaching happens inside the task, not as a separate lesson. One concept at the moment it becomes necessary sticks better than a syllabus.

## Do

1. **Name the concept and why it matters here.** "This is backpressure. It matters now because the producer can outrun the consumer, and the queue will grow until memory is gone." A concept introduced without a decision that depends on it is trivia.
2. **Explain the mechanism, not the label.** "A semaphore caps concurrent holders; when the cap is reached, callers wait instead of spawning more work." The label can be looked up later; the mechanism is what transfers.
3. **Use the smallest concrete case.** Three lines of trace, or two numbers and a comparison, beat a paragraph of abstraction. Show it on the user's own system where possible.
4. **Connect it to what the user already knows.** Check the notes: if they already used the idea correctly, say "you already did this when you bounded the retries" instead of explaining from zero.
5. **State the failure it prevents.** Concepts stick to consequences. "Unbounded retries without jitter synchronise every client and turn a blip into a thundering herd."
6. **Stop when the decision is understood.** Do not complete the textbook. If the user needs more later, offer one line of follow-up, not a lecture now.
7. **Check with a prediction, once, and only when useful.** "Given that, what happens to latency when the queue fills?" is a check of the model, not a test of the user. If they miss, explain the missing link; do not repeat the question.

## Check

Could the user now predict the system's behaviour in a new but related case? If yes, the concept landed. If no, the model was told, not transferred.

## Trap

Label-dropping ("use a mutex"), analogies that quietly break, re-explaining what the notes say is known, and turning a needed concept into an unrequested course. Do not confuse familiarity with understanding; the user saying "makes sense" is not evidence the model predicts anything.
