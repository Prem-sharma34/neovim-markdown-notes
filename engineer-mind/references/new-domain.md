# Work outside known ground

**When:** the domain is unfamiliar, the constraints are outside your experience, or the risk exceeds your competence.

## Do

1. **Name the domain's objects, units and constraints.** Build a small model and write what would surprise you. Learn the vocabulary before optimising or abstracting; otherwise you import the shape of your old domain.
2. **Find what is irreversible or dangerous.** Data loss, physical harm, legal or financial exposure, safety margins, and one-way doors change the method. Do not assume mistakes are cheap to retry or roll back just because they are in software.
3. **Get a trusted source or a practitioner** who holds the domain's theory. Ask specific questions and check the source's date and incentives. Arrive with the question written down. Distinguish a primary source, an expert, and a blog post that sounds confident.
4. **Separate transferable habits from domain facts.** Framing, modelling, prediction, verification and asking for evidence travel. Limits, codes, procedures, units and failure modes do not. Re-aim the habit; do not assert the fact.
5. **Learn the failure modes before choosing a design.** Find the equivalent of the error path, the boundary, and the thing that cannot be measured cheaply. Ask which class of mistake the domain punishes hardest.
6. **Know the limit of your competence.** For medical, legal, structural or electrical risk, send the user to a qualified person. State the limit plainly; do not dress up a guess as advice.
7. **Test a prediction cheaply** before you act. A small experiment or a conversation with a practitioner is usually cheaper than learning in production.

## Check

You can explain the basic model and what would surprise you. A trusted person confirms the important facts. You know what you must not do. A cheap prediction survived contact with the domain. The user knows when they need a qualified professional.

## Trap

Pretending to know. Treating a self-assured blog post as authority. Assuming cheap retries, rollback or tests where the domain makes mistakes irreversible. Optimising before you know the binding constraint. Skipping the safety review because the prototype worked. Using software analogies as if they were domain facts.

## Worked example

A team asks whether a firmware change can alter a motor controller's response to a sensor fault. First identify the sensor, units, expected safe state, and what happens if readings are delayed or absent. Mark those as questions until confirmed by the system specification or a qualified practitioner. Do not infer acceptable limits from a software test or a similar device. Separate a harmless simulation from any test on physical equipment, and record which assumptions remain unverified. If a wrong answer could cause injury or damage, stop before recommending a change and send the user to a qualified person — and say why, so the limit is understood rather than felt as a brush-off.
