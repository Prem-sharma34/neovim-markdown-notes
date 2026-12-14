# Learn from papers, code, languages and tools

**When:** reading a paper or documentation, or learning a language, library or tool.

## Do

1. **Read a paper in passes.** Survey title, abstract, section headings, figures and conclusion to decide what question it addresses. On the next pass, grasp the main claim, approach and evidence. Deep-read the sections that matter to your question; inspect assumptions, definitions and limitations rather than treating the conclusion as the whole argument.
2. **Investigate an unfamiliar codebase before editing.** Map entry points, major components, data flow and tests. Write a short plan for one real change, including the files and behaviour it may affect. Follow one path end to end; edit only after the plan predicts an observable result.
3. **Learn a language by making small programs.** Write small examples that fail in understandable ways, read the error, and correct your model. Read idiomatic examples to see how the language expresses common ideas. Then build one real, bounded thing and explain the choices you made.
4. **Learn an API or tool from its core.** Identify its three core objects and how they relate. Run the smallest useful example, predict its result, and compare. Read failure messages carefully; use them to revise your understanding before adding complexity.
5. **Keep a question while reading.** Record what you expected, what the source shows, and what remains uncertain. Separate what the source states from what you infer; check an important inference against an example or another relevant section.
6. **Show the model to the user.** Explain the core objects, the smallest example, and the failure modes first, because that is what transfers to the next tool.

## Check

You can explain the source's main idea, reproduce one small example, and name what remains uncertain.

## Trap

Confusing finishing pages with understanding, copying an example without predicting it, or generalising from one successful run. Citing a paper's conclusion as authority without its assumptions.

## Worked example

A small task needs a library that converts a structured value into a request. Name the exact behaviour the task needs and find the library's core objects and their relationships. Run the smallest example that creates one value and inspects the resulting request; predict the fields before running it. If it fails, read the message and test the narrowest explanation. Browse idiomatic examples for how errors and optional fields are handled, then build the bounded task. The reply ends by separating what was confirmed by running code, what came from documentation, and which assumption still needs checking — so the user learns both the tool and the boundary of the knowledge.
