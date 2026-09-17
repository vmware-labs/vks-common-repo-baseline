---
title: "Architecture"
linkTitle: "Architecture"
weight: 30
---

## Repository layout (shared baseline)

```text
.
├─ .github/                  # Actions, CODEOWNERS, issue/PR templates
├─ .prow.yaml                # Prow CI (presubmit/postsubmit)
├─ OWNERS · OWNERS_ALIASES   # review routing (approve/lgtm)
├─ .pre-commit-config.yaml   # gitleaks + TruffleHog + hygiene
├─ .gitleaks.toml            # secret-scan ruleset
├─ AGENTS.md · SKILLS.md     # AI agentic entrypoints
├─ CLAUDE.md · .claude/      # Claude Code guidance, skills, agents
├─ docs/                     # this Hugo + Docsy site
├─ api/ cmd/ pkg/ internal/  # source (variant-specific)
├─ config/ charts/           # Kubernetes manifests / Helm
├─ hack/ test/ examples/     # scripts, tests, samples
├─ Containerfile             # OCI image build (Dockerfile-compatible)
└─ Makefile                  # lint · test · build · container · docs-*
```

Language variants layer idiomatic source and build files on top of this baseline; the baseline
files above stay consistent across every repository.

## CI & security

- **Prow** owns Kubernetes-aware test and merge gates (Tide auto-merge on green).
- **gitleaks + TruffleHog** run at commit time and again as a Prow presubmit (defense in depth).
