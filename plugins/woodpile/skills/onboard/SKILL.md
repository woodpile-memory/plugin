---
name: onboard
description: Onboarding pack for someone joining a mission — what it is, who is who, what is decided, what is open, what changed recently, each line sourced. Use when a newcomer asks to get up to speed.
argument-hint: "[project] [topic, e.g. 'tech' or 'planning']"
allowed-tools: mcp__plugin_woodpile_woodpile__ls mcp__plugin_woodpile_woodpile__read mcp__plugin_woodpile_woodpile__grep mcp__plugin_woodpile_woodpile__recall mcp__plugin_woodpile_woodpile__reflect mcp__plugin_woodpile_woodpile__query
---

Build an onboarding pack for a teammate joining this mission, from the woodpile memory only,
following the woodpile-memory skill (freshness, trust, citations). Topic: $ARGUMENTS

If $ARGUMENTS names no project, ask which one, listing those of `records/project/`, and stop. Start by
recalling the project and reading its record with what is linked to it; `query` gives counts and current statuses of backlog, risks
and test campaigns.

Write, in the user's language, concise, each line sourced by document and date (or the record's title):

- **The mission in 5 lines** — client, goal, scope in and out, current phase, key dates (planned
  and actual).
- **Who is who** — client and our side, role, who decides what; flag people who left and their
  successor.
- **Decisions in force** — each with its date; mention what it replaced when it changed.
- **What is open** — risks, blocking issues, open commitments, with owner and due date.
- **Last 3 weeks** — what changed, newest first.
- **Pitfalls** — stale documents, drafts, homonyms, numbering shared between projects, anything
  that would mislead a newcomer.
- **Questions to ask** — gaps the memory cannot answer, and whom to ask.
