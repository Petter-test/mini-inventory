# Quality Guardrails (Harness) - IOE

## 1. Development Rules
- **Branching**: All features must be developed on branches prefixed with `feat/` or `exp/`.
- **Commits**: Follow conventional commits (e.g., `feat:`, `fix:`, `docs:`).

## 2. Testing Standards
- **Unit Tests**: Mandatory for all new service logic in `inventory/services/`.
- **Integration Tests**: Required for API endpoints and critical views.
- **Coverage**: Aim for minimum 80% code coverage on core business logic.

## 3. Code Quality
- **Linting**: All Python code must pass `flake8` or `black` formatting.
- **Review**: Mandatory peer review for PRs targeting `main`.

## 4. CI/CD Integration
- Automated tests must pass before any merge.
- Docker builds must be verified for production parity.

## 5. Feedback Loop
- Weekly review of system logs to identify performance bottlenecks.
- User feedback from the `inventory/` views to be incorporated into SpecKit updates.
