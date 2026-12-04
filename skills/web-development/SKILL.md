---
name: web-development
description: Build, change, and deploy modern websites and web applications using a stack selected for the specific use case.
---

# Web Development

## Start a new project

1. Ask the user to confirm the site or application type first, even if the brief suggests one.
2. Once the user confirms the type, propose a tech stack and ask the user to confirm it, including the frontend, backend, data store, commerce platform, and deployment target where applicable.
3. Wait for both confirmations before scaffolding the project, installing dependencies, or starting implementation.

## Content-heavy sites

- Preferred application stack: Astro with TypeScript for documentation, blogs, marketing sites, and other content-led websites.
- Use Astro components for mostly static HTML and add client-side islands only where interaction needs them.
- Preferred deployment stack: Cloudflare Pages for a static build; use an Astro-supported managed runtime such as Cloudflare Workers or Google Cloud Run when server rendering or server routes are required.

### Mainland China deployment

- For audiences primarily in mainland China, prefer a mainland-capable Chinese cloud provider and verify domain, filing, and content requirements before deployment.
- For a static Astro build in mainland China, consider Alibaba Cloud OSS for the generated files and Alibaba Cloud CDN for delivery; mainland CDN acceleration requires ICP filing for the domain.
- For Astro server rendering in mainland China, use Alibaba Cloud ECS when direct server control is wanted, or evaluate Alibaba Cloud SAE with a container image when managed application operations are preferred.
- Treat ECS as infrastructure the team must configure and maintain; use Docker for packaging and Nginx as a reverse proxy only when that setup needs them.

#### Further reading

- [Host static websites](https://help.aliyun.com/zh/oss/user-guide/hosting-static-websites)
- [Access OSS over HTTPS](https://help.aliyun.com/zh/oss/user-guide/access-oss-by-https-protocol)
- [Accelerate content with CDN](https://help.aliyun.com/zh/oss/user-guide/cdn-acceleration)
- [Configure CORS](https://help.aliyun.com/zh/oss/user-guide/configure-cross-origin-resource-sharing)
- [Configure hotlink protection](https://help.aliyun.com/zh/oss/user-guide/hotlink-protection)
- [Query logs in real time](https://help.aliyun.com/zh/oss/user-guide/real-time-log-query)

## React applications with server rendering

- Preferred application stack: Next.js App Router with TypeScript for React applications that need server rendering, routing, or integrated server features.
- Preferred deployment stack: Vercel for a managed Next.js deployment; use a container platform such as Google Cloud Run or AWS ECS on Fargate when the user prefers their existing cloud provider or wants a portable container deployment.
- Check current framework and hosting support before relying on platform-specific features.

## Application interfaces

- This category includes client-heavy applications, internal tools, dashboards, and installable mobile-friendly web apps.
- Preferred application stack: React, TypeScript, and Vite when the interface can be a client application backed by a separate API; choose Next.js when server rendering or integrated server features are useful.
- Preferred deployment stack: Cloudflare Pages for a static frontend, with a Rust API deployed separately to Google Cloud Run or AWS ECS on Fargate; use a single managed app platform when it supports the chosen frontend and backend requirements.
- Add Progressive Web App features only when offline access, installation, or push notifications are required.

## E-commerce

- Preferred commerce stack: Odoo when its integrated e-commerce, inventory, CRM, and business applications fit the requirements.
- Preferred deployment stack: Odoo Online for standard configuration, Odoo.sh when custom modules or a managed development workflow are needed, or self-host Odoo when infrastructure control is required.
- Consider Shopify when the priority is a managed storefront with minimal infrastructure work.
- Consider Medusa or Saleor when a custom React storefront and an API-first/headless commerce model are requirements; do not replace Odoo without a concrete need.

## APIs and backend services

- Preferred application stack: Rust for APIs and backend services, using Axum as the initial framework choice unless the repository, integrations, or requirements favor another Rust framework.
- Add a database, queue, or cache only when the application requirements need it; for relational data, consider PostgreSQL and a Rust-compatible client or query layer.
- Preferred deployment stack: Google Cloud Run for a managed container runtime, or AWS ECS on Fargate when the user already uses AWS; use Cloudflare Workers for workloads that fit its Rust/WebAssembly runtime and APIs.
- Use self-hosting when the user requires infrastructure control, a private/on-premises environment, or another concrete operational constraint.

## Real-time applications

- Preferred application stack: React with TypeScript for the frontend and Rust for the backend; evaluate Axum or Actix Web based on current WebSocket/SSE support, required integrations, and project fit.
- Choose WebSockets for bidirectional interaction and server-sent events for one-way server-to-client updates when those transports fit the experience.
- Preferred deployment stack: a managed container platform that supports the app's connection lifetime and scaling needs, such as Google Cloud Run or AWS ECS on Fargate; consider Cloudflare Workers when its runtime and connection limits fit the workload.
- Verify current connection, timeout, concurrency, and scaling limits before choosing a real-time host.

## Shared deployment choices

- Managed cloud services reduce server operations; choose among Cloudflare, Google Cloud, AWS, or another provider based on runtime support, existing accounts, regions, data needs, cost, and team experience.
- Self-hosting means the team provisions and maintains the server, operating system, network access, updates, backups, monitoring, and recovery.
- Self-host when infrastructure control, private/on-premises deployment, or a concrete cost or compatibility requirement justifies that operational work.
- Use Docker when the selected host accepts or benefits from container images.
- Use Ubuntu, Nginx, and systemd when operating a Linux server directly; managed platforms usually provide the corresponding runtime, routing, TLS, and process management.
- Treat Google Cloud Storage and similar object storage as a place for files, media, and backups, not as a general application runtime.
- Always provide a `Makefile` for each web project as the top-level command interface, with relevant targets such as `dev`, `build`, `test`, and `deploy`.
- Have Make targets call the project's package scripts, Rust commands, or provider CLI rather than duplicating their underlying workflows; include `deploy` when a deployment target is configured.
- Check current official documentation for supported runtimes, framework adapters, connection limits, regions, pricing models, and deployment paths before implementing provider-specific setup.

## Testing practices

- Choose tests around user-visible behavior and likely regressions; avoid testing implementation details that can change without changing behavior.
- Use a balanced test set: focused unit tests for logic, integration tests for boundaries such as APIs and databases, and a small set of end-to-end tests for critical user journeys.
- For React and Astro TypeScript code, use the repository's existing test stack; when starting fresh, consider Vitest for unit/component tests, Testing Library for user-facing component behavior, and Playwright for browser end-to-end tests.
- For Rust services, use `cargo test` for unit, integration, and documentation tests; test HTTP routes and database behavior through integration tests where those boundaries matter.
- For Odoo custom modules, use the test facilities supported by the project's Odoo version and exercise important business workflows such as pricing, inventory, checkout, and order state changes.
- For real-time features, test connection setup, message validation, authorization, disconnect/reconnect behavior, and failure handling; avoid relying only on tests that assert a successful connection.
- Keep tests isolated and deterministic with controlled data and dependencies; mock external services at the boundary and do not make routine tests depend on third-party uptime.
- Prefer accessible, user-facing locators and retrying assertions in browser tests; avoid fixed sleeps and brittle selectors tied to CSS classes or DOM structure.
- Run the narrowest relevant checks first, then broader existing checks when useful; report what ran and any failures without claiming unrun checks passed.

## Work through the request

- Inspect the repository and follow its established framework, package manager, and deployment conventions unless the user asks for a migration.
- For work on an existing project, state any necessary assumptions about an unspecified use case or deployment target and avoid inventing production infrastructure.
- Keep secrets out of source control and use the host's supported secret configuration.
- Implement the requested experience across the relevant frontend, server, data, and deployment layers.
- Report the chosen application and deployment stacks, meaningful tradeoffs, files changed, and verification performed.
- Do not claim a build, test, or deployment succeeded unless it was run and succeeded.
