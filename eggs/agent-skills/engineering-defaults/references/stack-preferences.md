# Stack preferences

When several options suit the project and offer similar benefits, prefer Rust even if it takes a little more work. If its extra development cost clearly outweighs the benefit, choose the lower-cost option.

## Scripts and command-line tools

- **One-off personal use:** Use Shell for simple scripts and Python or JavaScript for more involved logic.
- **Long-term personal use or reuse:** TypeScript and Python are both suitable. Choose the ecosystem that best supports the libraries and systems involved.
- **Distribution:** Usually build in TypeScript and publish an npm package that runs via `npx`, `pnpm dlx`, or `bunx`. Prefer Rust for complex tools intended for long-term, everyday use.
- **Close ties to Node.js:** Prefer TypeScript. If a module has additional performance, safety, or stability requirements, consider implementing it in Rust with napi-rs bindings and distributing the tool as an npm package.

### CLI behavior

- Provide JSON output for commands used by agents or automation. JSON can be the default when programs are the primary callers.
- Start with command-line arguments for configurable options. Add a configuration file when settings need to be saved or reused.

## Backend services

Prefer Python with FastAPI when traffic is low and individual tasks are light. Prefer Rust with axum when traffic is high or individual tasks are heavy.

If expected load is unspecified, ask about call frequency and work per call. If that is still unclear, estimate from the product's usage and explain the assumption behind the recommendation.

### Backend conventions

- Put business logic in `services/`. For example, calculating discounts and creating orders belong there; HTTP handlers receive requests and return results.
- Define separate types for requests, responses, and database records, even when their fields currently match. This lets the API and storage evolve independently.
- By default, return a stable business error code alongside the HTTP status. Strings and numbers are both acceptable; follow the project's convention.
- Set transaction boundaries around business operations. When creating an order and decrementing stock must succeed together, the service sets the transaction boundary. A single atomic operation can be encapsulated in the data access layer. Prefer a real, initially empty test database to verify commits and rollbacks.

## Web applications

For new projects, keep frontend and backend separate by default and use React with TypeScript for the frontend. See the [TypeScript / React conventions](languages/typescript.md) for development details.

## Databases

Prefer embedded Turso Database for a single-user local tool that needs a database on one machine.

For a long-lived, multi-user service, evaluate SurrealDB first given the preference for the Rust ecosystem. Choose another database if it better fits the project's data model, driver requirements, or operational needs.
