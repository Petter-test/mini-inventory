# Agent Workflow Instructions

This repository follows a structured workflow for implementing new features or making significant changes. You MUST follow these steps:

## 1. Feature Proposal (PRP)
Before writing any code, create a new PRP file in `.prp/` based on `.prp/feature-template.md`.
- File name format: `.prp/YYYYMMDD-feature-name.md`
- Precisely describe the background, requirements, and implementation plan.

## 2. Implementation
Implement the feature as described in the PRP. Ensure you:
- Follow existing coding standards.
- Write or update tests.
- Verify changes manually if necessary.

## 3. Update OpenSpec
The `openspec/system.md` file is the "Source of Truth". After implementation, you MUST update this file to reflect the changes.
- Use **Delta Markers** to indicate changes.
- Format:
  ```markdown
  [DELTA:ADD]
  - New feature description
  [/DELTA:ADD]

  [DELTA:UPD]
  - Updated feature description (was: old description)
  [/DELTA:UPD]

  [DELTA:DEL]
  - Deleted feature description
  [/DELTA:DEL]
  ```

## 4. Verification
Run all tests and perform manual checks to ensure the implementation matches the PRP and the updated OpenSpec.
