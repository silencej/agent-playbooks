---
name: ap-web-development
description: Specialize software development for websites, web applications, SaaS, frontend, backend web APIs, and full-stack projects. Use for web design, development, redesign, web architecture, accessibility, SEO/GEO, browser testing, performance and web integrations. Extends the software-development skill.
---

# Web Development

## Start a new project

1. Ask the user to confirm the site or application type first, even if the brief suggests one.
2. Once the type is confirmed, propose a tech stack covering the frontend, backend, data storage, commerce platform, and deployment target as applicable.
   Use `references/web-stacks.md` for stack and hosting options.
3. Ask the user to explicitly confirm the proposed stack, either on its own or as part of approving the project design.
4. Start scaffolding, dependency installation, and implementation only after both confirmations and any applicable design approval.

## Work with the software-development skill

Use `software-development` for scope, specifications, architecture decisions, design approval, implementation, and verification.
If it is not already loaded, read it from the skill catalog or from `../software-development/SKILL.md` relative to this skill directory.
When AI coding tools materially contribute to implementation, follow `../software-development/references/ai-assisted-development.org`.
For existing projects, follow the established stack and tooling unless the user requests a change.

If the core skill cannot be accessed, disclose this and use this fallback: inspect and scope; for substantial work prepare requirements, design, architecture, acceptance criteria and plan; stop for explicit approval before implementation; use test-first incremental development where practical; run and report relevant verification; keep documentation synchronized.
For small authorized fixes use a focused regression workflow.
Do not let missing skill files bypass approval or verification.

## Web-specific discovery and design (before approval)

Read `references/web-design.md`.
Establish the site/application purpose, audiences, conversions or user outcomes, critical flows, page inventory and URL structure, content needs, localization, accessibility, device and browser support, and measurable quality targets.
Reuse the existing design system; do not silently redesign unrelated UI.
Design mobile-first: establish content priority, navigation and core interactions for the smallest supported viewport, then progressively enhance for larger screens.
Choose breakpoints based on content and layout needs, and account for touch input, readable text and constrained network or device capabilities.
Define loading, empty, error, success, permissions and offline states where relevant.
For substantial UI changes, prepare wireframes or a layout specification before implementation and include them in the core approval package.
Use `assets/WEB-DESIGN.md` as a supplement to the core SPEC, not a competing specification.

## Website analytics

Use [analytics best practices](analytics/bestPractices.org) when choosing analytics tools, tracking acquisition or visitor paths, instrumenting interactions and conversions, or auditing analytics privacy and accuracy.
Define the decision, event triggers and allowed data before installing tags, then verify actual payloads and reconcile outcomes with business records.

## Web architecture

Evaluate the rendering approach (static, SSR, client-side, or hybrid), hosting/runtime, data fetching and caching, state management, API contracts, authentication/authorization, data storage, content management, background jobs, integrations, failure handling and observability as applicable.
Prefer existing stack and minimal client-side JavaScript where suitable; don't impose a framework.
Record significant choices as core ADRs.
Consider progressive enhancement, semantic HTML, server-side validation, secrets, trust boundaries, tenant isolation, privacy and consent, dependencies and operational cost.
Design migration, rollback and compatibility for public routes and contracts.

## Web implementation and testing (after approval)

Provide a top-level `Makefile` with relevant targets such as `dev`, `build`, and `test`.
Include `deploy` when a deployment target is configured.
Have each target delegate to the project's existing scripts or CLI commands.

Apply the core test-first cycle.
Read `references/web-testing.md` for web quality checks.
Use unit tests for logic; component tests for interactions; integration/contract tests for APIs, persistence and external boundaries; browser tests for critical user journeys.
For static layout/content, use visual and semantic/browser verification rather than artificial unit tests.
Test keyboard navigation, focus, accessible names, responsive layout, loading/error/empty/success states, and realistic device/browser targets.
Do not silently accept new visual baselines.

For public discoverable pages, verify relevant metadata, canonical URLs, indexing directives, sitemap, structured data, internal links, semantic content and performance.
For GEO, prioritize useful, accurate, clearly sourced, crawlable content; do not promise placement or citations in AI answers.
For private apps, ensure appropriate access control and indexing exclusions; robots directives are not access controls.

## Web verification and delivery

Apply the core definition of done, plus the applicable web acceptance criteria: verified routes, journeys and UI states; responsive and accessibility checks; relevant security, SEO and performance checks; build and deployment configuration verification.
Report browsers/viewports, test commands, results and missing checks.
Distinguish lab from real-user measurements, and automated accessibility checks from full conformance.
Never claim deployment or production measurements without evidence.
For public release, check integration configuration, consent/analytics and rollback readiness where applicable; do not deploy without authorization.
