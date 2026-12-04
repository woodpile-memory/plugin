---
name: since
description: What changed on the mission since a date — decisions, status changes, new risks, meetings, documents. Use when someone comes back after an absence or asks "what's new since…".
argument-hint: "<date, e.g. 2026-10-01 or 'last monday'> [project]"
allowed-tools: mcp__plugin_woodpile_woodpile__ls mcp__plugin_woodpile_woodpile__read mcp__plugin_woodpile_woodpile__grep mcp__plugin_woodpile_woodpile__recall mcp__plugin_woodpile_woodpile__reflect mcp__plugin_woodpile_woodpile__query
---

List what changed on this mission since $ARGUMENTS, from the woodpile memory only, following
the woodpile-memory skill.

1. If several projects are granted (`ls /`) and $ARGUMENTS names none, ask which one, listing them,
   and stop.
2. Read the project's `activity.md` (the writes of the last 30 days, newest first) and list
   `documents/` for the documents dated after the date; read the ones that matter. `query` gives
   backlog, risk or incident status counts.
3. Report, newest first, each line sourced by document and date (or the record's title):
   - decisions taken or reversed (and what they replace),
   - plan and date changes,
   - status changes (backlog, risks, incidents, tests),
   - new people, departures, role changes,
   - new open questions or blockers.
4. End with what needs the reader's attention first.
