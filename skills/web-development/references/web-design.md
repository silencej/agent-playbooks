# Web design and architecture checklist

Use the core specification and ADR templates. Add this domain detail only when relevant; avoid duplicate requirements or separate approval records.

## Product and UX

- Target audiences, jobs to be done, conversion goals, critical journeys and non-goals.
- Sitemap, routes, content ownership, navigation, URL conventions, redirects, localization and mobile-first behavior.
- Wireframes, responsive layouts, design tokens, typography, spacing, reusable components and visual reference sources.
- Form validation, error recovery, loading/empty/success states, permissions, keyboard and focus behavior.
- Measurable acceptance criteria per critical flow and viewport. Specify the accessibility target and supported browsers/devices.

## Architecture

- Rendering choice (static/SSR/CSR/hybrid), hosting/runtime, caching, data loading and state management. Compare alternatives in ADRs where significant.
- API/data contracts, validation, authentication and authorization, tenant boundaries, rate limits, persistence, retries and idempotency where appropriate.
- Integration ownership, secrets, test environments, privacy/consent, observability, deployment and rollback.
- Performance budgets, resource loading, image optimization, font strategy, and JavaScript cost; define lab or field measurement conditions.
- Public site: metadata, semantic HTML, indexing, canonical URLs, sitemap, structured data, locale URLs/hreflang when applicable, redirects, analytics and conversion instrumentation. GEO: useful factual content and transparent sourcing; measure outcomes rather than promise rankings.
- Private site: explicit access controls, no public caching of private responses, appropriate indexing exclusions.

For a small landing page, use a concise core SPEC with relevant web sections. For a larger web project, link a separate WEB-DESIGN document, design-system references and architecture ADRs from the core specification.
