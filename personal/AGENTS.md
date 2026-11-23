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

## Project inputs and handoff

- When I ask you to save or organize project inputs, use `inputs/index.org` as the entry point for personal thoughts and questions, customer issues, mentor feedback, and other sources.
  Keep small collections in sections by source in `inputs/index.org`.
  When a source warrants a separate file, move its entries into a file such as `myThoughts.org`, `customer-issues.org`, or `mentor-feedback.org`, and link to it from `inputs/index.org`.
- Record the date, source, and enough context to understand each input.
  If the original already lives elsewhere, write a short summary and link to it.
  Keep customer records in their source system and include only shareable information in the repository.
  When organizing inputs, preserve their meaning and open questions, and distinguish original feedback from later judgments.
- Use `status.org` at the project root for handoff.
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
