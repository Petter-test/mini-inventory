# SpecKit Flow and Guidelines

## Workflow Overview

This project follows the **Spec-Driven Development (SDD)** methodology using GitHub Spec Kit. All development should follow these steps:

1.  **Understand & De-risk**: Use `/speckit.clarify` if there are ambiguities.
2.  **Define**: Use `/speckit.specify` to establish or update the baseline specification in `specs/spec.md`.
3.  **Plan**: Use `/speckit.plan` to create a detailed implementation strategy.
4.  **Tasking**: Use `/speckit.tasks` to generate actionable development tasks.
5.  **Implement**: Use `/speckit.implement` to execute the code changes.

## Crucial Synchronization Rule

> [!IMPORTANT]
> **Always update the spec after implementation.**
> After every feature or task is completed, you **MUST** go back and update the corresponding `specs/*.md` files. This ensures that the documentation and the actual codebase stay in perfect sync. Do not consider a task complete until the specification reflects the current state of the system.

## Available Slash Commands

- `/speckit.constitution`: Establish project principles.
- `/speckit.specify`: Create or update baseline specification.
- `/speckit.plan`: Create implementation plan.
- `/speckit.tasks`: Generate actionable tasks.
- `/speckit.implement`: Execute implementation.
- `/speckit.analyze`: Cross-artifact consistency & alignment report.
- `/speckit.checklist`: Generate quality checklists.
