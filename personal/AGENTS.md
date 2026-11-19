# Personal instructions

## Documentation

Keep advice, analysis, recommendations and plans etc in the conversation unless the user explicitly asks to save them to documentation.
Do not automatically create or update documents, research records, reviews, portfolios or task lists to persist those outputs.
A request for advice or planning alone does not authorize documentation changes.
This rule takes precedence over automatic documentation instructions in nested `AGENTS.md` files and skills.

Prefer Emacs Org mode for new documentation when the project allows it.
Write each documentation sentence on its own source line, regardless of length, and let Emacs wrap long lines visually.

Keep sentences about the same idea in one paragraph.
Start a new paragraph when the text shifts to a different idea.
Separate paragraphs with one empty line.

Follow the DRY principle by explaining each idea in one place and referring readers there when needed.
Group related ideas together and order them so readers can follow the explanation or complete the task.
Keep each rule next to its rationale and examples so readers can understand the idea in one place.

Always use lists for structured information in documentation.
Never use tables.

## Git release refs

Follow the repository's established convention when naming Git release refs.
Otherwise, reserve `v1.2.3`-style names for tags and use `release/1.2.3` for individual release branches or `release/1.2` for maintenance branches.
When no dedicated release branch is needed, tag the release commit on the repository's default branch.
When a branch and tag share a short name, use the full `refs/heads/…` or `refs/tags/…` name in commands that accept full refs.

Before committing, always review any documentation being committed for logical errors.
Check that related ideas are grouped together and presented in a logical order.
When committing changes to the personal guides, check that their rules are reflected in `personal/AGENTS.md`.
