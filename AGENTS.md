# IOE Agent Workflow & Documentation System

This project follows a structured documentation and development workflow to ensure clarity, quality, and maintainability.

## Documentation Framework

### 1. SpecKit (What)
- **Location**: `specs/`
- **Purpose**: Defines the functional requirements and specifications. It answers **What** the system should do.
- **Key File**: `specs/functional_spec.md`

### 2. BMAD (How)
- **Location**: `docs/`
- **Purpose**: Plans the implementation and architecture. It answers **How** the features will be built.
- **Key Files**: `docs/prd.md` (Product Requirement Document), `docs/architecture.md` (Architecture Design).

### 3. Harness (Guardrails)
- **Location**: `.harness/`
- **Purpose**: Provides quality guardrails and testing standards. It ensures the **Integrity** and **Quality** of the system.
- **Key File**: `.harness/rules.md`

## Workflow

1.  **Define What**: Start with **SpecKit** to establish clear functional requirements.
2.  **Plan How**: Use **BMAD** to design the product requirements and technical architecture based on the specifications.
3.  **Enforce Quality**: Apply **Harness** rules during development to ensure code quality, testing coverage, and architectural alignment.
4.  **Feedback Loop**: Results from the Harness phase (tests, logs) should inform updates to SpecKit and BMAD.
