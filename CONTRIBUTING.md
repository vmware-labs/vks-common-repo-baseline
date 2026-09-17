# Contributing

Thanks for contributing to a **VKS Platform App Engineering** repository. This baseline standardizes
how we review, test, and merge across every team repo.

## Before you start

- You must be a **`vmware-labs` org member** and on the **`vks-app-eng-maintainers`** team.
- Install the local git hooks: `pre-commit install`.

## Workflow

1. **Branch** from `main` (e.g. `feat/<short-desc>`, `fix/<short-desc>`).
2. **Commit** using [Conventional Commits](https://www.conventionalcommits.org/)
   (`feat:`, `fix:`, `docs:`, `chore:`, …).
3. **Run checks locally** before pushing:
   ```bash
   pre-commit run --all-files
   make lint test
   ```
4. **Open a PR.** Prow presubmits run automatically (lint, tests, `gitleaks`/`TruffleHog`,
   docs build). Keep the PR green.
5. **Review & merge** are OWNERS-based:
   - A reviewer applies `/lgtm`.
   - An approver applies `/approve`.
   - **Tide** merges automatically once required contexts pass and labels are present.

## Reviews (Prow / OWNERS)

`OWNERS` and `OWNERS_ALIASES` define reviewers and approvers. Add yourself to the appropriate
group when you take ownership of an area.

## Secrets

**Never commit secrets.** `gitleaks` and `TruffleHog` block commits and PRs that contain them.
If a secret is exposed, rotate it immediately — git history cannot be trusted to forget it.

## Docs

Docs are code. Update the relevant page under `docs/content/en/…` in the same PR as your change.
Preview with `make docs-serve`.
