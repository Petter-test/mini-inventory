# OpenSpec Workflow

This repository follows the OpenSpec development process. All changes to the system should follow these three phases:

## 1. Propose
Before implementing any significant change, propose it by updating the relevant specifications in the `openspec/` directory. Use the Delta marking format to indicate what is being proposed.

- `<!-- ADDED -->`: New feature or component.
- `<!-- MODIFIED -->`: Changes to existing behavior.
- `<!-- REMOVED -->`: Deprecation or removal of functionality.

## 2. Apply
Once the proposal is agreed upon, implement the changes in the source code. Ensure that the code implementation aligns perfectly with the updated specification in `openspec/`.

## 3. Archive
After the changes are merged and verified, the Delta markers in `openspec/` should be removed (clean state) or moved to a historical record if necessary, signifying that the proposal has become part of the system's "source of truth".
