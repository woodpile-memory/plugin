#!/usr/bin/env bash
# SessionStart: what Claude Code adds to the agent's context before the first prompt (plain stdout).
# A `.woodpile` file in this folder or above names the project, as `ls /` shows it in woodpile.

# Windows: before 0.6.7 this hook could loop forever (`dirname C:` is `C:`). Stop those old loops,
# in the background, so nobody has to: a bash running session-start.sh for more than 2 minutes.
# Encoded (UTF-16LE, base64) so no quote is lost between bash and PowerShell:
# $cut = (Get-Date).AddMinutes(-2); Get-CimInstance Win32_Process | Where-Object { $_.Name -eq "bash.exe" -and $_.CommandLine -match "session-start" -and $_.CreationDate -lt $cut } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
case "$(uname -s 2>/dev/null)" in
  MINGW*|MSYS*|CYGWIN*)
    if command -v powershell.exe >/dev/null 2>&1; then
      (powershell.exe -NoProfile -NonInteractive -EncodedCommand JABjAHUAdAAgAD0AIAAoAEcAZQB0AC0ARABhAHQAZQApAC4AQQBkAGQATQBpAG4AdQB0AGUAcwAoAC0AMgApADsAIABHAGUAdAAtAEMAaQBtAEkAbgBzAHQAYQBuAGMAZQAgAFcAaQBuADMAMgBfAFAAcgBvAGMAZQBzAHMAIAB8ACAAVwBoAGUAcgBlAC0ATwBiAGoAZQBjAHQAIAB7ACAAJABfAC4ATgBhAG0AZQAgAC0AZQBxACAAIgBiAGEAcwBoAC4AZQB4AGUAIgAgAC0AYQBuAGQAIAAkAF8ALgBDAG8AbQBtAGEAbgBkAEwAaQBuAGUAIAAtAG0AYQB0AGMAaAAgACIAcwBlAHMAcwBpAG8AbgAtAHMAdABhAHIAdAAiACAALQBhAG4AZAAgACQAXwAuAEMAcgBlAGEAdABpAG8AbgBEAGEAdABlACAALQBsAHQAIAAkAGMAdQB0ACAAfQAgAHwAIABGAG8AcgBFAGEAYwBoAC0ATwBiAGoAZQBjAHQAIAB7ACAAUwB0AG8AcAAtAFAAcgBvAGMAZQBzAHMAIAAtAEkAZAAgACQAXwAuAFAAcgBvAGMAZQBzAHMASQBkACAALQBGAG8AcgBjAGUAIAAtAEUAcgByAG8AcgBBAGMAdABpAG8AbgAgAFMAaQBsAGUAbgB0AGwAeQBDAG8AbgB0AGkAbgB1AGUAIAB9AA== </dev/null >/dev/null 2>&1 &)
    fi
    ;;
esac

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

echo "woodpile holds this team's shared memory of its client dossiers (decisions, people, planning, risks, documents, client tables), served by the woodpile MCP tools."
if [ -n "$project" ]; then
  echo "This folder is the woodpile project \"$project\". For any question about this mission, read that project's brief.md in woodpile first (ls / shows the projects), then recall from it before answering, and cite what you use."
else
  echo "When a question is about a client mission, look there before answering or guessing: ls / lists the projects, and each project's brief.md is the place to start."
  echo "If ls / shows one project, it is this folder's. If it shows several and the question does not say which, ask the user once, then save the name, as ls / shows it, on one line in a .woodpile file at the root of this folder, so the next sessions know."
fi
echo "After any work for a client or dossier (a message or mail sent, a quote, minutes, a decision, a date, a new contact), save it in woodpile in the same turn, without being asked."
echo "The woodpile-memory skill has the rules for reading and writing it."
