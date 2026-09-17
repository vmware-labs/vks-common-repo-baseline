# SKILLS.md

Reusable, repository-specific **skills** (procedures/workflows) that AI agents can invoke so their
behavior stays consistent with team patterns. Machine-readable skill definitions live in
`.claude/skills/`; this file is the human-readable catalog.

## Baseline skills

| Skill | When to use | Definition |
|---|---|---|
| `open-pr` | Prepare a Conventional-Commit branch + PR that passes baseline gates | `.claude/skills/open-pr/` |
| `add-adr` | Scaffold a new Architecture Decision Record under `docs/content/en/adr/` | `.claude/skills/add-adr/` |
| `write-runbook` | Add an operational runbook page in the Docsy site | `.claude/skills/write-runbook/` |
| `secret-triage` | Respond to a gitleaks/TruffleHog finding (rotate, remove, document) | `.claude/skills/secret-triage/` |

> The `.claude/skills/*` directories ship empty in the baseline (`.gitkeep`). Populate them as the
> team authors skills; additions propagate to variants via baseline sync (one-pager §6.8).

## Adding a skill

1. Create `.claude/skills/<name>/SKILL.md` describing trigger, steps, and guardrails.
2. Add a row to the table above.
3. Open a PR — the docs/CI gates apply to skills too.
