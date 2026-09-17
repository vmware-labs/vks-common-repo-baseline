# CLAUDE.md

Guidance for Claude Code in this repository. Complements the tool-agnostic `AGENTS.md`
(read that first for commands and conventions).

## Golden rules

- Follow `AGENTS.md` for setup, commands, and conventions.
- **Never commit secrets**; respect the gitleaks/TruffleHog gates.
- Keep the mandatory CI gates (`secret-scan`, `docs-build`) intact.
- Update `docs/content/en/…` alongside code changes.
- Prefer small, reviewable PRs using Conventional Commits.

## Repo map

- `.prow.yaml` — CI jobs (presubmit/postsubmit)
- `OWNERS` / `OWNERS_ALIASES` — review routing
- `.pre-commit-config.yaml`, `.gitleaks.toml` — commit-time validation
- `docs/` — Hugo + Docsy documentation site
- `.claude/` — skills, subagents, and settings for reproducible agentic runs

## Skills & subagents

- Skills: `.claude/skills/` (catalog in `SKILLS.md`)
- Subagents: `.claude/agents/`
- Settings: `.claude/settings.json`

## Notes for variants

Language variants extend this file with stack-specific build/test guidance. Do not duplicate the
golden rules — reference them.
