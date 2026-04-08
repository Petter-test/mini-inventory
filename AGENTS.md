# Agent Instructions for IOE Inventory Management System

## 🧠 Context Awareness
Before starting any task, **always** read the files in the `memory-bank/` directory. This will provide you with the project's goals, architecture, current state, and technical context.

1. `memory-bank/projectbrief.md`: Understand the "Why" and scope.
2. `memory-bank/productContext.md`: Understand user needs and how the product works.
3. `memory-bank/systemPatterns.md`: Understand the architecture and code organization.
4. `memory-bank/techContext.md`: Understand the tech stack and environment.
5. `memory-bank/activeContext.md`: Understand current focus and recent changes.
6. `memory-bank/progress.md`: Understand what's done and what's next.

## 🛠️ SpecKit Workflow (Four Steps)
When implementing new features or making significant changes, follow the SpecKit four-step process:

### 1. Specify (`specify`)
- Review existing specs in `specs/`.
- Create or update the module specification (`.spec.md`) for the new feature.
- Define models, fields, and core functional requirements.

### 2. Plan (`plan`)
- Create a detailed technical plan based on the specification.
- Map out which files need to be modified or created.
- Consider dependencies and potential side effects.

### 3. Tasks (`tasks`)
- Break the plan down into small, actionable tasks.
- Sequence tasks logically (e.g., Models -> Services -> Views -> UI).

### 4. Implement (`implement`)
- Execute the tasks one by one.
- Verify each step with tests or manual checks.
- Keep the `memory-bank/` updated as you progress.
