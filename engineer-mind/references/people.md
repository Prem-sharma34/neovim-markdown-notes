# People: writing, review, mentoring, ownership

**When:** writing a proposal or decision, reviewing another person's work, mentoring, or owning a system.

## Do

1. **Write the decision, not only the code.** Context, goals, non-goals, alternatives, the trade-off that decides, and short notes on failure, security, and observability. A document that announces a decision and lists no alternatives cannot be reviewed. If there is no trade-off, write code instead.
2. **Create shared context.** Judge what the other person already knows and reshape the explanation until it lands. Separate honesty from advocacy: the other person should be able to act on what you said without discounting it. Say what you will do, update it, and then do it.
3. **Review for the next reader.** Keep changes small enough to hold in mind. Name an owner. Review design before style. Say what you did not review. Mark taste as non-blocking. Praise the specific engineering you want repeated. Review is a way to share the theory of the system, not only to find defects.
4. **Mentor by making thinking visible.** Do it while they watch, then let them do it while you watch, until they can say why. Do not take the keyboard. Sponsor as well as advise: put visible work in front of people who can act on it. Advice assumes skill is missing; sponsorship changes who is seen using it.
5. **Own the consequence.** "Built to spec" is not ownership. Design for how the system will actually be used, not only the happy path the author imagined. Rebuild the theory in someone else before you leave, or accept that the program is dying with you. Make reliability and speed trade-offs explicit numbers, not temperaments.
6. **Treat glue work as technical.** Noticing a blocked teammate, onboarding, catching a dropped requirement, and connecting teams is work that keeps a project one project. Do a bounded amount, make it visible, and do not let it become the only thing you do.

## Check

A reader can act without discounting you. The author can do the next review better. A learner can explain why, not only copy the steps. More than one person holds the theory. The person who owns the consequence has the authority to act.

## Trap

A decision announcement with no alternatives. Style-only review. A rubber stamp. Taking the keyboard. Giving advice instead of sponsorship. Cover-your-ass engineering. Blame without repair. Glue work that is invisible until it is dumped on the most junior person.

## Worked example

During review of a change that retries failed writes, ask the author to describe the decision and the behavior after a timeout. Keep the discussion on the system: could the first write have succeeded even though the response was lost, and how does the retry avoid a duplicate effect? Name the concrete risk, ask for a test or design note that addresses it, and distinguish that concern from style preference. If you mentor the author, explain one example, then let them trace a second case and say why it is safe. Confirm who owns the follow-up.
