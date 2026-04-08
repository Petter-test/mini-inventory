# Kiro Four-Stage Process Guide

This project follows the **Kiro four-stage documentation process** for managing specifications and development. All agents working on this codebase should adhere to this structure.

The documentation is located in the `.kiro/specs/` directory.

## 1. Requirements (`.kiro/specs/requirements.md`)
- **Purpose**: Define *what* the system should do from a user's perspective.
- **Syntax**: Use **EARS (Easy Approach to Requirements Syntax)**.
  - **Ubiquitous**: The <system name> shall <system response>.
  - **Event-driven**: When <trigger>, the <system name> shall <system response>.
  - **State-driven**: While <in a specific state>, the <system name> shall <system response>.
  - **Unwanted Behavior**: If <undesired condition>, then the <system name> shall <system response>.
  - **Optional**: Where <feature is included>, the <system name> shall <system response>.

## 2. Design (`.kiro/specs/design.md`)
- **Purpose**: Define *how* the requirements are implemented technically.
- **Content**: System architecture, data models, API endpoints, third-party integrations, and UI/UX layout.

## 3. Tasks (`.kiro/specs/tasks.md`)
- **Purpose**: Break down the design into actionable work items.
- **Content**: Checklists organized by phases or modules. Track progress using Markdown checkboxes (`- [x]` or `- [ ]`).

## 4. Implementation Notes (`.kiro/specs/implementation-notes.md`)
- **Purpose**: Capture technical details discovered or required during implementation.
- **Content**: Setup instructions, environment variables, deployment steps, and known caveats.

---

### Agent Instructions
1. When starting a new feature, update the `requirements.md` first.
2. Reflect the technical plan in `design.md`.
3. List the necessary steps in `tasks.md`.
4. As you implement, record any critical technical notes in `implementation-notes.md`.
5. Always ensure the documentation is in sync with the actual state of the codebase.
