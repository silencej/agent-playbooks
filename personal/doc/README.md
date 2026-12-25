# Documentation

## When to save conversation outputs

Keep advice, analysis, recommendations and plans etc in the conversation unless the user explicitly asks to save them to documentation.
Do not automatically create or update documents, research records, reviews, portfolios or task lists to persist those outputs.
A request for advice or planning alone does not authorize documentation changes.
This rule takes precedence over automatic documentation instructions in nested `AGENTS.md` files and skills.

## Save question and answer exchanges

When explicitly asked to save a question and answer, add it to the project-root `README.org` when a related user guide can be combined with the FAQ without making the file too long; otherwise, use the project-root `faq.org`.
In the FAQ, use the question as the Org heading and put the answer directly beneath it.
Do not add a date or separate Question and Answer headings to FAQ entries.
When the FAQ grows large enough that readers have trouble scanning it, group related questions under top-level topic headings and use each question as a nested heading.
Keep groups broad and recognizable, and add a table of contents only if it helps navigation.
Keep these exchanges out of `inputs/index.org`.

## File format

Prefer Emacs Org mode for new documentation when the project allows it.

## Source lines

Write each documentation sentence on its own source line, regardless of length, and let Emacs wrap long lines visually.
Keeping sentences on separate lines makes Git diffs easier to review because editing one sentence usually changes just its own source line.

## Paragraphs

Keep sentences about the same idea in one paragraph.
Start a new paragraph when the text shifts to a different idea.
Separate paragraphs with one empty line.
Use blank lines between paragraphs, headings, and distinct list groups to give readers visual breathing room.
Avoid dense blocks, but do not add empty lines after every sentence or between tightly related list items.

## Preserve detail when saving

When saving material to a document, preserve approximately the same useful level of detail as the source or conversation.
Do not compress a detailed explanation, exchange, or plan into a short summary unless the user asks for a summary.
Retain relevant reasoning, examples, caveats, and decisions while removing repetition and organizing the material for readability.

## Organization

Follow the DRY principle by explaining each idea in one place and referring readers there when needed.
Group related ideas together and order them so readers can follow the explanation or complete the task.
Keep each rule next to its rationale and examples so readers can understand the idea in one place.
Use headings to separate distinct topics or rules when that improves scanning; avoid adding headings to short, coherent sections without a navigation need.

## Lists for mobile reading

Always use lists for structured information in documentation.
Never use tables.

Lists keep structured information readable on mobile screens, where wide table columns can require horizontal scrolling.

## Project inputs and handoff

Follow the [shared instructions](../AGENTS.md#save-prompt-history) when asked to save or organize project inputs.
Grouping entries by source keeps their context easy to find, and splitting a growing section into a linked file keeps the index easy to scan.

Follow the [shared instructions](../AGENTS.md#save-question-and-answer-exchanges) for the location and format of explicitly requested question and answer exchanges, including when to group FAQ entries by topic.

For example, summarize a reported export failure in `inputs/index.org` and link to the customer ticket in its source system.
If customer issues later need their own file, move the entry to `inputs/customer-issues.org` and link to the file from the index.
If the issue becomes active work, add “Confirm which export formats are affected” to `status.org` and link to the input entry so the next person or agent can pick up the work without duplicating the background.
