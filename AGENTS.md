# BDD Workflow Guidelines

To ensure the quality and maintainability of the IOE Inventory Management System, we follow a Behavior-Driven Development (BDD) approach using Gherkin syntax.

## Development Process

1.  **Define Requirements**: Before implementing a new feature, create a `.feature` file in the `features/` directory. Use Gherkin syntax (Feature, Scenario, Given, When, Then) to describe the expected behavior from a user's perspective.
2.  **Step Definitions**: Once the feature is defined, implement the corresponding step definitions. These should bridge the Gherkin steps to the actual code (e.g., using a library like `behave` or `pytest-bdd`).
3.  **Implement Feature**: Write the code to make the scenarios pass.
4.  **Verification**: Ensure that the feature works as expected by running the BDD tests and any other relevant unit or integration tests.

## Rules for Agents

- Always look for or create a `.feature` file before starting work on a new feature.
- When a feature is completed, ensure that the step definitions and tests are fully implemented and passing.
- Maintain existing `.feature` files and update them if requirements change.
