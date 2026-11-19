# Agent Playbooks repository instructions

This repository maintains personal instructions and reusable skills for Codex, Gemini CLI, and Claude Code.
Use `design.org` for the repository layout, installation behavior, and skill conventions.
Write each documentation sentence on its own source line so Emacs can wrap long lines visually.

Keep shared personal instructions in `personal/AGENTS.md` and repository maintenance guidance in this file.
Keep the rationale and examples for personal instructions in the topic guides under `personal/`.
Put each topic in `personal/<topic>/README.md` and organize sections by idea.
Keep each rule with its rationale and examples in the same section.
Reflect each guide's rules in the corresponding topic in `personal/AGENTS.md`.
Review the rationale and examples for consistency with the rules.
When changing installation paths, keep the design and installer in sync.
Keep each reusable workflow in its own directory under `skills/` with a `SKILL.md` and any supporting files.
Keep credentials, customer records, and session logs outside the repository.
