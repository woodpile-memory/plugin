#!/usr/bin/env bash
# SessionStart: what Claude Code adds to the agent's context before the first prompt (plain stdout).
# A `.woodpile` file in this folder or above names the project this folder is about.

dir="${CLAUDE_PROJECT_DIR:-$PWD}"
project=""
# Up to the root, at most 64 levels: on Windows `dirname C:` is `C:`, so stop when it no longer climbs.
depth=0
while [ -n "$dir" ] && [ "$depth" -lt 64 ]; do
  if [ -f "$dir/.woodpile" ]; then
    project=$(grep -v -e '^[[:space:]]*#' -e '^[[:space:]]*$' "$dir/.woodpile" | head -n 1 | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' | cut -c1-120)
    break
  fi
  parent=$(dirname "$dir")
  [ "$parent" = "$dir" ] && break
  dir=$parent
  depth=$((depth + 1))
done

echo "woodpile holds this team's shared memory of its clients and projects (decisions, people, planning, risks, documents, client tables), served by the woodpile MCP tools."
if [ -n "$project" ]; then
  echo "This folder is about the project \"$project\". For any question about this mission, recall \"$project\" in woodpile before answering, and cite what you use."
else
  echo "When a question is about a client, a project or its people, recall it there before answering or guessing: one recall covers every memory the user can read."
fi
echo "After any work for a client or project (a message or mail sent, a quote, minutes, a decision, a date, a new contact), save it in woodpile in the same turn, without being asked."
echo "When the user says goodbye and you left them something to do themselves (a mail you drafted and they send), ask in one short question whether it is done, and save the answer (status done)."
echo "The woodpile-memory skill has the rules for reading and writing it."
