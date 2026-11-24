---
name: engineering-defaults
description: Use when choosing a stack, developing a new project or feature, or reviewing code. Covers module boundaries, interface design, maintainability checks, and language-specific engineering conventions.
---

# Engineering defaults

When adding a feature to an existing project, start with its conventions and nearby code. Keep the current stack if it meets the need. If there is a concrete limitation, reconsider only the part it affects.

For a new project, or when an existing project needs a new technology, consult the [stack preferences](references/stack-preferences.md). Explain which requirement drives the recommendation.

## Engineering quality and maintainability

- **Organize modules by responsibility.** Keep code together when it implements the same behavior and usually changes together. Entry points receive input, call business logic, and return results. For example, a CLI command and an HTTP endpoint that both create orders should call the same order creation logic and handle their own input and output.
- **Keep implementation details inside the module.** Name public operations in domain terms and expose only what callers need. For example, expose a cancel-order operation that checks which states allow cancellation, rather than making each caller check and update the state itself.
- **Make business rules independently testable.** Separate calculations and decisions from network, file, and database operations. Test a discount rule directly with order data; use a database to verify transactional behavior.
- **Review the boundaries before committing.** Is the same rule scattered across several places? Does a caller depend on a module's internals? Address these issues within the scope of the change and run the checks for the language in use.

## Language conventions

For development and review, read the matching guide in the [language directory](references/languages/). Each file is named after the language in lowercase English.
