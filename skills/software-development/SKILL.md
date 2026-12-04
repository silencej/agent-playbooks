---
name: software-development
description: Plan, design, implement, test, review, and maintain software using specification-driven development, architecture decisions, human approval, ATDD, TDD, and incremental delivery. Use for new projects, features, refactoring, bug fixes, libraries, SDKs, CLIs, backend services, desktop, mobile, AI, and web software; scale the process to risk and complexity.
---

# Software Development

## Principles

- Optimize for validated user value, correctness, maintainability, security, and operational reliability rather than code volume.
- Follow repository instructions, existing conventions, and higher-priority constraints; preserve unrelated changes.
- Treat Git-tracked specifications, contracts, tests and code as complementary sources of truth. Resolve inconsistencies rather than silently choosing one.
- Use the simplest design that meets requirements. Record significant trade-offs; avoid speculative abstractions and duplicate documentation.
- For web-facing work also consult the `web-development` skill if available. Its rules specialize this workflow, not replace it.

## 1. Discover and classify

Inspect repository instructions, existing specifications, relevant code, tests, tooling and constraints. Identify the user objective, intended outcome, current behavior, scope, non-goals, acceptance criteria, and risks. Record assumptions and ask only for decisions that materially affect the result.

Classify the work:
- **Small fix:** localized, low-risk change consistent with existing requirements and architecture. Use a focused plan, regression test and verification; no new full design package or extra approval needed for an explicitly requested fix.
- **Substantial change:** new project, significant feature, architecture/API/schema change, or meaningful security, privacy, compatibility, deployment or data risk. Follow the full workflow and approval gate. If unclear, assess impact rather than relying on lines of code.
- **Planning/review only:** inspect and propose; do not implement unless subsequently authorized.

## 2. Specify and design

Read `references/documentation.org` and use `assets/SPEC.org` and `assets/ADR.org` as appropriate. Prefer Emacs Org mode for software project documentation when the project allows it, and follow established repository conventions when they require another format. Reuse existing project documents. Define functional and non-functional requirements, measurable acceptance criteria, design, interfaces, data models, error/failure behavior, dependencies, security, privacy, performance, observability, deployment and migration/rollback as applicable. Evaluate meaningful alternatives and record rationale and consequences. Mark unresolved decisions as proposed, not accepted. For regulated or high-risk software follow applicable quality processes in addition to this skill.

Review requirements and design for logical errors, contradictions, ambiguity, missing cases, infeasible constraints and untestable statements. Check that workflows, interfaces, data and state transitions fit together; cover normal, boundary, failure, recovery and migration paths as applicable. Trace requirements to observable acceptance criteria and identify assumptions and unresolved decisions. Use product design practices when people interact with the software: understand users and their goals, map important journeys, consider usability and accessibility, and account for feedback, empty, loading, error and success states. Reuse the product's design system and established interaction patterns where available.

Involve relevant perspectives early enough to affect the design. Depending on scope and risk, seek review from product/domain stakeholders, test or QA, UI/UX and accessibility, IT/IS or operations, security, privacy, data, support, and other affected teams. Match roles to the decisions they can validate; do not require every role on small changes. If direct specialists are unavailable, identify the perspective as unreviewed, perform appropriate analysis, and surface decisions that need a stakeholder. Never claim a person or role reviewed or approved work unless they actually did.

## 3. Human approval gate

For substantial work, present scope, requirements, design, architectural decisions and alternatives, acceptance criteria, implementation plan, risks and unresolved decisions. Write or update planning documents when authorized. Stop before production code edits, implementation tests, dependency installation, migrations or deployment until the user explicitly approves the relevant baseline. Read-only discovery and authorized planning documents are permitted. Approval already given for the same unchanged baseline is sufficient. An implementation request alone is not approval of an unreviewed substantial design; a planning-only request never authorizes implementation. Record approval only when actually given. Do not fabricate an approval or treat silence as consent.

If scope, public contracts, security boundaries or major architecture must change during implementation, stop affected work, propose the revision and obtain approval. Do not require approval for routine implementation choices within the accepted baseline. Approval is a procedural gate, not a security permission or authorization for destructive actions, spending, external commitments or deployment.

## 4. Plan implementation

Split approved work into small, reviewable vertical slices or testable increments, each delivering observable value or a verifiable capability. Map requirements to acceptance criteria, tests and tasks; identify dependencies, migration/rollback, compatibility and release criteria. Reuse tooling; justify significant new dependencies.

## 5. Implement with ATDD and TDD

Read `references/testing.org` for test design and verification. For each increment:
1. Derive acceptance examples from the approved specification and select the right test level.
2. Write a focused automated test for new behavior or a regression. Run it and confirm it fails for the expected reason, not due to an invalid setup.
3. Implement the minimum correct change and run the focused test to establish Green.
4. Refactor without changing intended behavior; rerun focused and relevant regression tests.
5. Verify realistic integration and failure paths, and update traceability/task status using actual results.

Use test-first for deterministic logic, contracts and defects when practical. For exploratory spikes, visual/content changes, hardware-dependent or stochastic systems, use suitable characterization, acceptance, simulation, evaluation or manual verification; explain any test-first exception. Do not weaken tests, change expected behavior or hide failures to obtain a pass. Do not overfit the implementation to a narrow test case.

## 6. Verify and review

Run applicable project commands for tests, formatting/lint, type/static analysis, build, and domain-specific checks. Review diffs for correctness, security, privacy, compatibility, scope drift, unintended edits and secrets. Check requirements against evidence. Never claim execution or passing results that did not occur; explicitly distinguish passed, failed, and not run. Do not deploy, publish, commit or push unless authorized by the task or established repository workflow; destructive or external actions need appropriate authorization.

## 7. Deliver and maintain

Report the outcome, changed files, acceptance criteria status, actual commands/results, deviations, limitations, residual risks, and next actions. Synchronize affected specifications, ADRs, tests and implementation. Maintain small reviewable changes; do not label incomplete work complete.

## Definition of done

- Approved requirements and acceptance criteria satisfied or explicitly incomplete.
- Relevant verification run and results reported; blockers are not concealed.
- Contracts, compatibility, error behavior, and security implications addressed as applicable.
- Significant decisions and changes documented; no unintended scope drift.
- Release/deployment status stated accurately.
