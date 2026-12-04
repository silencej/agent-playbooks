# Web testing and quality guide

Use the repository's existing tools and conventions. For a new TypeScript project, consider Vitest for unit tests, Testing Library for components, Playwright for browser tests, axe-core for accessibility and Lighthouse CI for performance/SEO. These are examples, not mandatory dependencies.

## Test selection

- Unit: pure business logic, validation, calculations, authorization decisions and edge cases.
- Component: observable behavior, accessible interactions and loading/error/empty/success states.
- Integration: API contracts, database transactions, permissions, idempotency, external integration failure and recovery.
- End-to-end: critical user journeys using realistic browser interactions and isolated test data.
- Visual: approved layout, responsive breakpoints, typography, screenshots when useful. Review visual changes deliberately; do not update baselines blindly.
- Accessibility: keyboard operation, focus, names/labels, contrast and automated checks. Automated checks alone do not establish WCAG conformance.
- Performance/SEO: project-specific thresholds and measurement conditions, metadata, canonical URLs, sitemap, robots directives, and relevant Core Web Vitals.
- Security: server-side validation, authentication/authorization, tenant isolation where applicable, secret handling, injection and abuse cases. Test with authorized environments and safe data.

## ATDD example

Requirement R-001: A visitor submits a valid contact form and receives confirmation.

- Given a valid submission, when the form is submitted, then the lead is stored once and confirmation appears.
- Given invalid input, when submitted, then an accessible validation error appears and no lead is created.
- Given an unavailable integration, then the approved failure/retry behavior is applied without falsely reporting success.

Map cases to automated checks and implementation slices. Use test-first cycles for deterministic behavior. Keep tests independent, avoid unnecessary mocks and fixed sleeps, and test observable contracts rather than private internals.

## Verification evidence

Report command, status (pass/fail/not run), and any material output or limitation. Distinguish tests written from tests executed. Avoid blanket claims of coverage or readiness. For a newly discovered requirement, update the specification and obtain approval if it changes scope before changing expectations.
