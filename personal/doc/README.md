# Documentation

## When to save conversation outputs

Keep advice, analysis, recommendations and plans etc in the conversation unless the user explicitly asks to save them to documentation.
Do not automatically create or update documents, research records, reviews, portfolios or task lists to persist those outputs.
A request for advice or planning alone does not authorize documentation changes.
This rule takes precedence over automatic documentation instructions in nested `AGENTS.md` files and skills.

## File format

Prefer Emacs Org mode for new documentation when the project allows it.

## Source lines

Write each documentation sentence on its own source line, regardless of length, and let Emacs wrap long lines visually.
Keeping sentences on separate lines makes Git diffs easier to review because editing one sentence usually changes just its own source line.

## Paragraphs

Keep sentences about the same idea in one paragraph.
Start a new paragraph when the text shifts to a different idea.
Separate paragraphs with one empty line.

## Organization

Follow the DRY principle by explaining each idea in one place and referring readers there when needed.
Group related ideas together and order them so readers can follow the explanation or complete the task.
Keep each rule next to its rationale and examples so readers can understand the idea in one place.

## Lists for mobile reading

Always use lists for structured information in documentation.
Never use tables.

Lists keep structured information readable on mobile screens, where wide table columns can require horizontal scrolling.
