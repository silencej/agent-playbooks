# Documentation and design guide

Use existing repository conventions. Markdown in Git is a practical default. Scale detail to risk and complexity, and avoid creating documents for their own sake.

## Small project or focused feature

Use `SPEC.md` or `docs/specs/<feature>.md`, covering objective, scope, requirements, design, acceptance criteria, plan, verification and approval. Start with `assets/SPEC.md`. Keep repository conventions in `AGENTS.md` or the project's equivalent.

## Larger systems

Split as needed:
- `docs/PRODUCT.md`: users, problem, business or operational value, success metrics, scope and non-goals.
- `docs/REQUIREMENTS.md`: functional and non-functional requirements, constraints, business rules, acceptance criteria.
- `docs/DESIGN.md`: workflows, behavior, algorithms, interfaces, state machines, failure paths and relevant UX.
- `docs/ARCHITECTURE.md`: system context, components, deployable units, dependency direction, data and API contracts, trust boundaries, operations and observability. Use lightweight C4 context/container diagrams or sequence diagrams when useful.
- `docs/TESTING.md`: risk-based test strategy, test data, tools, environments, commands and CI gates.
- `docs/ROADMAP.md`: ordered increments, dependencies, status and release criteria.
- `docs/adr/NNN-title.md`: significant decisions, alternatives, rationale and consequences; use `assets/ADR.md`.
- `docs/specs/<feature>.md`: focused feature specifications.

## Traceability and approval

Use stable IDs when valuable: objective -> requirement -> acceptance criterion -> task -> verification evidence. Reference existing content rather than copy it. Summarize the proposed baseline, alternatives, risks, testable criteria and implementation plan for review. Mark approval pending until actually given; record the approved revision or commit when available. Preserve history of superseded decisions. Apply relevant regulatory and quality processes for high-risk or regulated software.
