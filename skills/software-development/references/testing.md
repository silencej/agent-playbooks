# Testing and verification guide

Choose tests by risk, observable contracts and cost, not coverage percentages alone. Use existing tools unless there is a justified reason to change.

## Test levels and techniques

- Unit: pure functions, domain rules, calculations, edge cases and invariants.
- Integration: real or representative boundaries, databases, serialization, external service errors, retries, transactions and permissions.
- Contract: API, ABI, CLI, file formats, protocol and backwards compatibility.
- System/acceptance: critical end-to-end workflows with representative inputs and isolated test data.
- Regression/characterization: reproduce defects; pin existing behavior before refactoring.
- Property-based/fuzz tests: useful for parsers, algorithms and invariants; use bounded inputs and reproducible failures.
- Performance/reliability: measurable workload, environment, thresholds, latency, memory, concurrency and fault recovery when relevant.
- Security: trust boundaries, untrusted input, authorization, secret handling and abuse cases in authorized environments.
- AI/ML: representative held-out data, deterministic checks where possible, task-specific metrics and thresholds, uncertainty and regression evaluations; avoid leakage.
- Hardware/SDK: representative target environments, integration harnesses, compatibility and resource measurements where relevant.

## ATDD and TDD

Define acceptance examples before implementation (Given/When/Then is optional). Map them to tests and tasks. In TDD establish Red with an observed expected failure, Green with a minimal correct implementation, then Refactor with behavior preserved. If test-first is impractical, explain the exception and select an appropriate alternative. Use deterministic fixtures, isolated tests, controlled randomness and bounded waits. Mock only when useful; verify important real boundaries. Never silently rewrite expected results or skip failed checks.

## Evidence

Record test command, status (pass/fail/not run), material output, and environment or limitations. Include static checks, builds and relevant manual verification. Distinguish tests authored from tests run, coverage from correctness, local verification from release readiness. For changed requirements, update the approved specification before changing test expectations.
