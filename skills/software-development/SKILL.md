---
name: ap-software-development
description: Plan, design, implement, test, review, and maintain software using specification-driven development, architecture decisions, human approval, Agile feedback, ATDD, TDD, DevSecOps, and incremental delivery. Use for new projects, features, refactoring, bug fixes, AI-assisted coding, vibe coding, libraries, SDKs, CLIs, backend services, desktop, mobile, AI, and web software; scale the process to risk and complexity.
---

# Software Development

## Principles

- Optimize for validated user value, correctness, maintainability, security, and operational reliability rather than code volume.
- Follow repository instructions, existing conventions, and higher-priority constraints; preserve unrelated changes.
- Treat Git-tracked specifications, contracts, tests and code as complementary sources of truth. Resolve inconsistencies rather than silently choosing one.
- Use the simplest design that meets requirements. Record significant trade-offs; avoid speculative abstractions and duplicate documentation.
- Deliver small increments, learn from users and production, and adapt the next increment; use Agile methods to support feedback rather than adding ceremony by default.
- Integrate security and privacy across requirements, design, implementation, verification, release and operations, scaling controls to risk.
- For web-facing work also consult the `web-development` skill if available. Its rules specialize this workflow, not replace it.
- When AI coding tools materially contribute to implementation, read `references/ai-assisted-development.org`.

## 1. Discover and classify

Inspect repository instructions, existing specifications, relevant code, tests, tooling and constraints. Identify the user objective, intended outcome, current behavior, scope, non-goals, acceptance criteria, and risks. Record assumptions and ask only for decisions that materially affect the result.

Classify the work:
- **Small fix:** localized, low-risk change consistent with existing requirements and architecture. Use a focused plan, regression test and verification; no new full design package or extra approval needed for an explicitly requested fix.
- **Substantial change:** new project, significant feature, architecture/API/schema change, or meaningful security, privacy, compatibility, deployment or data risk. Follow the full workflow and approval gate. If unclear, assess impact rather than relying on lines of code.
- **Planning/review only:** inspect and propose; do not implement unless subsequently authorized.

## 2. Specify and design

Read `references/documentation.org` and use `assets/SPEC.org` as appropriate. Use `assets/ADR.org` only when the user explicitly asks to create an ADR. Prefer Emacs Org mode for software project documentation when the project allows it, and follow established repository conventions when they require another format. Reuse existing project documents. Define functional and non-functional requirements, measurable acceptance criteria, design, interfaces, data models, error/failure behavior, dependencies, security, privacy, performance, observability, deployment and migration/rollback as applicable. Evaluate meaningful alternatives and record the comparison, rationale and tradeoffs in the relevant architecture documentation. Mark unresolved decisions as proposed, not accepted. For regulated or high-risk software follow applicable quality processes in addition to this skill.

Review requirements and design for logical errors, contradictions, ambiguity, missing cases, infeasible constraints and untestable statements. Check that workflows, interfaces, data and state transitions fit together; cover normal, boundary, failure, recovery and migration paths as applicable. Trace requirements to observable acceptance criteria and identify assumptions and unresolved decisions. Use product design practices when people interact with the software: understand users and their goals, map important journeys, consider usability and accessibility, and account for feedback, empty, loading, error and success states. Reuse the product's design system and established interaction patterns where available.

Involve relevant perspectives early enough to affect the design. Depending on scope and risk, seek review from product/domain stakeholders, test or QA, UI/UX and accessibility, IT/IS or operations, security, privacy, data, support, and other affected teams. Match roles to the decisions they can validate; do not require every role on small changes. If direct specialists are unavailable, identify the perspective as unreviewed, perform appropriate analysis, and surface decisions that need a stakeholder. Never claim a person or role reviewed or approved work unless they actually did.

## 3. Human approval gate

For substantial work, present scope, requirements, design, architectural decisions and alternatives, acceptance criteria, implementation plan, risks and unresolved decisions. Write or update planning documents when authorized. Stop before production code edits, implementation tests, dependency installation, migrations or deployment until the user explicitly approves the relevant baseline. Read-only discovery and authorized planning documents are permitted. Approval already given for the same unchanged baseline is sufficient. An implementation request alone is not approval of an unreviewed substantial design; a planning-only request never authorizes implementation. Record approval only when actually given. Do not fabricate an approval or treat silence as consent.

If scope, public contracts, security boundaries or major architecture must change during implementation, stop affected work, propose the revision and obtain approval. Do not require approval for routine implementation choices within the accepted baseline. Approval is a procedural gate, not a security permission or authorization for destructive actions, spending, external commitments or deployment.

## 4. Plan implementation

Split approved work into small, reviewable vertical slices or testable increments, each delivering observable value or a verifiable capability. Map requirements to acceptance criteria, tests and tasks; identify dependencies, migration/rollback, compatibility and release criteria. Reuse tooling; justify significant new dependencies.

### Makefile

Create a `Makefile` for each new project as the discoverable, documented command interface.
For an existing project, follow its conventions and add or extend the `Makefile` when needed to expose common project tasks.
Include only useful targets, such as `install`, `dev`, `test`, `lint`, `build` and `clean`.
Have targets delegate to the project's established tools, document prerequisites, and keep the Makefile as the single top-level task interface.

### Incremental delivery

Integrate regularly, seek feedback at useful checkpoints, and use team retrospectives to improve the delivery process when the work spans an ongoing team effort.
Do not impose a named Agile framework or ceremony unless the project uses it or the user requests it.

## 5. Implement with ATDD and TDD

Acceptance Test-Driven Development (ATDD) brings product or customer, development, and testing perspectives together to define examples of acceptable feature behavior before implementation.
These examples clarify requirements and become acceptance criteria or tests; automate them when useful.
ATDD describes what the feature must do, while Test-Driven Development (TDD) uses focused code-level tests to guide implementation.
Use both practices together when they fit the task.

Read `references/testing.org` for test design and verification. For each increment:
1. Derive and agree on acceptance examples from the approved specification with the relevant stakeholders.
2. Select the right test level, then write a focused automated test for new behavior or a regression when practical. Run it and confirm it fails for the expected reason, not due to an invalid setup.
3. Implement the minimum correct change and run the focused test to establish Green.
4. Refactor without changing intended behavior; rerun focused and relevant regression tests.
5. Verify realistic integration and failure paths, and update traceability/task status using actual results.

Use test-first for deterministic logic, contracts and defects when practical. TDD is a feedback and design technique, not proof of correctness; verify the behavior at appropriate integration and acceptance levels too.
For exploratory spikes, visual/content changes, hardware-dependent or stochastic systems, use suitable characterization, acceptance, simulation, evaluation or manual verification; explain any test-first exception. Do not weaken tests, change expected behavior or hide failures to obtain a pass. Do not overfit the implementation to a narrow test case.

## 6. Verify and review

Run applicable project commands for tests, formatting/lint, type/static analysis, build, and domain-specific checks. In CI, automate appropriate checks such as tests, static analysis, dependency and secret scanning, and build verification; keep feedback fast and fix failures before merging or release.
Review diffs for correctness, security, privacy, compatibility, scope drift, unintended edits and secrets. Check requirements against evidence. Never claim execution or passing results that did not occur; explicitly distinguish passed, failed, and not run.
For production services, include deployment and rollback readiness, monitoring and observability, incident response, and user-centered reliability targets such as SLOs when appropriate. Treat vulnerability handling and operational learning as part of ongoing development.
Do not deploy, publish, commit or push unless authorized by the task or established repository workflow; destructive or external actions need appropriate authorization.

## Documentation

Identify the audiences affected by the change and update documentation for their tasks; do not create a document for every audience by default.
For a new project, start with one Org file per relevant audience, such as `docs/users.org`, `docs/api.org`, `docs/dev.org`, `docs/ops.org`, `docs/support.org`, `docs/security.org`, and `docs/product.org`.
Organize each file into task-focused sections, such as an FAQ in `docs/users.org` or troubleshooting in `docs/support.org`.
When an audience file becomes too large to navigate or maintain, split it into a directory such as `docs/users/` with `README.org` as its landing page and separate linked pages for its topics.
Keep specifications, architecture decisions, API schemas, and other canonical artifacts in their established locations, and link to them rather than duplicating their content.
Keep the current system architecture and technology comparisons in `docs/architecture.org`; when that grows too large, split it into `docs/architecture/README.org` and focused pages such as `docs/architecture/backend.org`.
For each significant technology choice, organize the comparison in this order: (1) summarize the task, needs, constraints and quality requirements; (2) compare credible technology stacks or frameworks that fit the task; (3) state the selected option and why it best fits; and (4) describe the future evolution plan, including growth needs and any vendor-neutrality goals.
Compare options against consistent criteria relevant to the task, such as delivery fit, team familiarity, security, reliability, performance, operating effort, lifecycle cost, ecosystem maturity, integration, portability and migration cost.
Explain material trade-offs, risks, assumptions and evidence; distinguish verified facts from estimates, and use a small proof of concept or benchmark when uncertainty could change the choice.
Make future plans conditional on plausible business or technical needs, and state review triggers that would justify revisiting the choice instead of designing for hypothetical scale.
For vendor neutrality, identify vendor-specific dependencies, the cost of avoiding them, and a practical migration path where portability matters.
Create an ADR only when the user explicitly asks for one, which signals an intentional request to record a major team decision.
Record only the decision and team agreement actually provided; do not invent approval or consensus, and mark unresolved details as proposed.
Link an explicitly requested ADR from the relevant architecture page and avoid duplicating the full comparison.
Read `references/documentation.org` for audience examples and documentation organization.

Common audiences include:
- Users: learn the product and complete tasks.
- Integrators and API consumers: connect systems and understand contracts, errors, and compatibility.
- Developers and contributors: set up, change, test, and extend the software.
- Operators and administrators: deploy, configure, monitor, back up, restore, and troubleshoot it.
- Support teams: diagnose reported problems and find safe workarounds.
- Security, privacy, and compliance roles: review data flows, controls, risks, and evidence when relevant.
- Product owners or decision-makers: understand behavior, limitations, costs, and service objectives when they need to make decisions.

## 7. Deliver and maintain

Report the outcome, changed files, acceptance criteria status, actual commands/results, deviations, limitations, residual risks, and next actions. Synchronize affected specifications, ADRs, tests and implementation. Maintain small reviewable changes; do not label incomplete work complete.

## Definition of done

- Approved requirements and acceptance criteria satisfied or explicitly incomplete.
- Relevant verification run and results reported; blockers are not concealed.
- Contracts, compatibility, error behavior, and security implications addressed as applicable.
- Significant decisions and changes documented; no unintended scope drift.
- Release/deployment status stated accurately.
