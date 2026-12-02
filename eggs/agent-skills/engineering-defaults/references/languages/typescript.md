# TypeScript / React conventions

## Tooling and code style

Use pnpm for web frontend dependencies. Prefer Bun for dependency management in pure TypeScript CLIs.

Choose one linting and formatting setup: Biome for both, or Oxlint for linting and Oxfmt for formatting. Use `tsrs` for TypeScript type checking and compilation. Use two-space indentation and single quotes. Name `.ts` and `.tsx` files in kebab-case, for example `user-profile.tsx`.

## React pages

Prefer shadcn/ui components. Use React Router when navigation between pages requires routing.

Place code according to where it is reused. A form used only on the orders page belongs with that page, for example in `pages/orders/components/order-form.tsx`. Put components, hooks, and models shared across pages in the top-level `components/`, `hooks/`, and `models/` directories, respectively.

Store shareable filters and page numbers in the URL so opening the link restores the same list view. Prefer TanStack Query when a list, detail view, and edit dialog share API data. After a change is saved, the affected views should show the updated data.

## Frontend checks before committing

Run linting, formatting checks, and TypeScript type checks (`tsrs --noEmit`) before every commit. Add production builds, behavior tests, and browser end-to-end tests as the change warrants.
