# Git release refs

## Release names

Follow the repository's established convention when naming Git release refs.
Otherwise, reserve `v1.2.3`-style names for tags and use `release/1.2.3` for individual release branches or `release/1.2` for maintenance branches.
When no dedicated release branch is needed, tag the release commit on the repository's default branch.

## Ambiguous refs

Git allows a branch and a tag to share a short name because they live in separate ref namespaces.
Unqualified names can be ambiguous, and how Git handles them depends on the command.
When a branch and tag share a short name, use the full `refs/heads/…` or `refs/tags/…` name in commands that accept full refs.
For example, use `refs/heads/v1.2.3` to identify the branch and `refs/tags/v1.2.3` to identify the tag.

## Documentation review before committing

Before committing, always review any documentation being committed for logical errors.
Check that related ideas are grouped together and presented in a logical order.
When committing changes to the personal guides, check that their rules are reflected in `personal/AGENTS.md`.
