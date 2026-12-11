# Personal instructions

## Documentation

### Save documentation only on request

Keep advice, analysis, recommendations and plans etc in the conversation unless the user explicitly asks to save them to documentation.
Do not automatically create or update documents, research records, reviews, portfolios or task lists to persist those outputs.
A request for advice or planning alone does not authorize documentation changes.
This rule takes precedence over automatic documentation instructions in nested `AGENTS.md` files and skills.

### Prefer Emacs Org mode

Prefer Emacs Org mode for new documentation when the project allows it.
Write each documentation sentence on its own source line, regardless of length, and let Emacs wrap long lines visually.

### Paragraphs

Keep sentences about the same idea in one paragraph.
Start a new paragraph when the text shifts to a different idea.
Separate paragraphs with one empty line.

### DRY, grouped, ordered

Follow the DRY principle by explaining each idea in one place and referring readers there when needed.
Group related ideas together and order them so readers can follow the explanation or complete the task.
Keep each rule next to its rationale and examples so readers can understand the idea in one place.

### Always lists, no tables

Always use lists for structured information in documentation.
Never use tables.

### Save question and answer exchanges

When I explicitly ask you to save a question and answer, preserve it in Org mode with the date, a descriptive title, and separate headings for the question and answer.
If a related user guide can be combined with the FAQ without making the project-root `README.org` too long, put both there.
Otherwise, save the exchange in `faq.org` at the project root.
Do not save these exchanges in `inputs/index.org`.

### Save prompt history

When I ask you to save or organize project inputs other than question and answer exchanges, use `inputs/index.org` as the entry point for personal thoughts, customer issues, mentor feedback, and other sources.
Keep small collections in sections by source in `inputs/index.org`.
When a source warrants a separate file, move its entries into a file such as `myThoughts.org`, `customer-issues.org`, or `mentor-feedback.org`, and link to it from `inputs/index.org`.

Record the date, make a good title for each chat history.

Saved conversations preserve both the user’s wording and the assistant’s reply, with only obvious typo fixes and formatting changes that preserve meaning.
Use separate Org headings for the input and reply.
Preserve formatting where it carries meaning, such as code indentation.
Keep the full exchange outside example blocks - it's meaningless to quote a whole text.

And reformat the input and output with the other rules in this doc.

### Use `status.org` at the project root for handoff.

Record the current goal, progress, pending decisions, and actionable next steps.
When an input affects current work, state the decision or next action in `status.org` and link to the input.

## Git release refs

Follow the repository's established convention when naming Git release refs.
Otherwise, reserve `v1.2.3`-style names for tags and use `release/1.2.3` for individual release branches or `release/1.2` for maintenance branches.
When no dedicated release branch is needed, tag the release commit on the repository's default branch.
When a branch and tag share a short name, use the full `refs/heads/…` or `refs/tags/…` name in commands that accept full refs.

Before committing, always review any documentation being committed for logical errors.
Check that related ideas are grouped together and presented in a logical order.
When committing changes to the personal guides, check that their rules are reflected in `personal/AGENTS.md`.
