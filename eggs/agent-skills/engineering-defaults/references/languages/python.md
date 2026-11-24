# Python conventions

For FastAPI services, see the [backend conventions](../stack-preferences.md#backend-conventions) for business logic, API models, and database tests.

## Tooling and types

Prefer the Astral toolchain: use uv for project environments, dependencies, and lockfiles, Ruff for linting and formatting, and ty for type checking.

Annotate function parameters and return types, including those of private helper functions.

## Before committing

Linting, formatting, and type checks must all pass. Run `uv run ruff check`, `uv run ruff format --check`, and `uv check`, respectively. If the project's uv version has no `check` subcommand, run `ty check` in the project environment.

When tests are needed, use pytest and ensure `uv run pytest` passes.
