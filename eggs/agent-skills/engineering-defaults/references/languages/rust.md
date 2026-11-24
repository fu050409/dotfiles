# Rust conventions

For axum services, see the [backend conventions](../stack-preferences.md#backend-conventions) for business logic, API models, and database tests.

## Project structure and runtime

Choose crate boundaries based on project size, the number of entry points, and actual reuse needs. Introduce Tokio when it offers a concrete benefit, such as handling concurrent I/O. Use a synchronous implementation when it fits better.

## Error handling

Use `thiserror` to define library error types and `anyhow` at application entry points to add context to failed operations.

Production code must not use `unwrap()` where it could panic. Enforce this with Clippy's `clippy::unwrap_used`; tests and examples may use it. In production, use `expect()` only when the program logic guarantees that the failure path is unreachable.

## Before committing

Run `cargo fmt --check`, `cargo check`, `cargo clippy -- -D warnings`, and `cargo test`. All four must pass. Treat every Clippy warning as a failure.
