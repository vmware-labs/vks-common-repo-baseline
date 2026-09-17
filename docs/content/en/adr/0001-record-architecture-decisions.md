---
title: "ADR-0001: Record architecture decisions"
linkTitle: "0001 Record ADRs"
weight: 1
---

- **Status:** Accepted
- **Date:** <PLACEHOLDER — YYYY-MM-DD>

## Context

We need a lightweight, in-repo way to record significant architectural decisions so context is not
lost. Docs are code in this baseline, so decisions should live and version alongside the code.

## Decision

We will keep Architecture Decision Records (ADRs) as Markdown under
`docs/content/en/adr/`, one file per decision, using this template. Each ADR states Context,
Decision, and Consequences and is reviewed via the normal PR/OWNERS flow.

## Consequences

- Decisions are versioned, reviewable, and published on the Docsy site.
- Superseded ADRs are kept for history and marked `Superseded by ADR-XXXX`.
