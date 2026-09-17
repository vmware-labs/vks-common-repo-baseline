# AGENTS.md

Tool-agnostic entrypoint for AI coding agents working in this repository.
See https://agents.md/ for the open format.

## Project

`<PLACEHOLDER — one-line description>`. Created from `template-baseline`
(VKS Platform App Engineering, `vmware-labs`). This baseline is Kubernetes-oriented and
standardizes CI (Prow), security (gitleaks/TruffleHog), and docs-as-code (Hugo + Docsy).

## Setup

```bash
pre-commit install        # required: secret-scan + hygiene hooks
make help                 # list all targets
```

## Common commands

| Task | Command |
|---|---|
| Lint | `make lint` |
| Test | `make test` |
| Build | `make build` |
| Container image | `make container` |
| Serve docs locally | `make docs-serve` |
| Build docs | `make docs-build` |
| Run all hooks | `pre-commit run --all-files` |

> Language variants override `lint`/`test`/`build` with language-specific tooling. Check the
> `Makefile` in the generated repo for the authoritative targets.

## Conventions

- **Branches:** `feat/…`, `fix/…`, `docs/…`, `chore/…`.
- **Commits:** Conventional Commits.
- **Reviews:** OWNERS-based (`/lgtm`, `/approve`); Tide auto-merges green PRs.
- **Docs are code:** update `docs/content/en/…` in the same PR as behavior changes.

## Guardrails (must)

- **Never commit secrets.** They are blocked by hooks and CI; if one leaks, rotate it.
- **Do not remove** the mandatory secret-scan or docs-build CI gates.
- **Do not edit** `LICENSE` or the Apache headers.
- Keep changes scoped and reviewable; prefer small PRs.

## Where things live

- CI jobs: `.prow.yaml` · reviewers: `OWNERS`, `OWNERS_ALIASES`
- Hooks: `.pre-commit-config.yaml`, `.gitleaks.toml`
- Docs site: `docs/` · Skills for agents: `SKILLS.md`, `.claude/skills/`
