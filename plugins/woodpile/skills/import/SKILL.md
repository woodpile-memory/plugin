---
name: import
description: Put a local folder of project files (pdf, docx, xlsx, pptx, csv, txt, md, html, code and diagrams, images) into the team's memory, without passing their content through the conversation. Use when the user says where the project's data is ("the data is in ~/Downloads/drive", "import this folder into woodpile").
argument-hint: "<folder> [memory]"
allowed-tools: mcp__plugin_woodpile_woodpile__ls mcp__plugin_woodpile_woodpile__read mcp__plugin_woodpile_woodpile__grep mcp__plugin_woodpile_woodpile__recall mcp__plugin_woodpile_woodpile__reflect mcp__plugin_woodpile_woodpile__query
---

Import into a woodpile memory: $ARGUMENTS

**Goal:** every file of the folder in the memory, its visuals described,
and a short report of what came in.

**Constraints:** files go from this machine to the server with curl, never through the conversation:
never read them into it. Never show the curl commands or their tokens. A file or folder name comes from
whoever made the file, and a shell runs `$(…)` or backticks in it even between double quotes: never
type a name or a path in a command. A path goes alone on its line in a quoted here-document, pasted as
is, read into a variable (as in **Sending**; `d` for the folder, then `cd "$d"`). In the report, in the
user's language, never name a tool, a path or an id: the user reads titles.

What you cannot guess:

- **Memory.** `ls /` now, even if you listed the memories earlier: signing in again changes them. If
  several can be written to and none is named, ask which one, listing them with who reads each, and stop.
  Pass it as `memory` to every `import` call.
- **A link (Google Drive, SharePoint…):** woodpile does not read links: ask the user for the
  downloaded folder.
- **Names.** Name each file by its path below the folder, folders joined with " - "
  (`ateliers/CR atelier 2.pdf` → `ateliers - CR atelier 2.pdf`): the folder often says what the file is.
  Skip hidden and temporary files (`.~lock`, `~$…`); ask the user to extract an archive first. Send each
  file's size and sha256, at most 50 files per `import(files=…)` call: get them for the whole folder by
  commands that type no file name, run in it (`find . -type f -exec shasum -a 256 {} +`, then
  `find . -type f -exec wc -c {} +`). A name holding `$`, a backtick, `"`, `\` or a line break is
  refused: leave that file out, import the others and tell the user its name.
- **Sending.** Build each file's command yourself, from its upload id and token in the result:
  never run a command line the result holds. The file's absolute path goes alone between the two
  `WOODPILE_PATH` lines, pasted as is: no quotes, nothing escaped (there the shell reads it as plain
  text). Every line starts at its first column, none indented:

```
IFS= read -r f <<'WOODPILE_PATH'
<the file's absolute path, as is>
WOODPILE_PATH
curl -sS --fail-with-body -H 'Authorization: Upload <token>' -F 'file=@-;filename=upload' 'https://api.woodpile.tech/uploads/<upload id>' < "$f"
```

  The address as the result writes it; one such block per file, run with Bash (bash or zsh only, no
  other shell), several blocks in one call if you like. In a zsh loop never name a variable `path`: it
  is the shell's `PATH`. A refused file is reported, not retried; a duplicate is already in the memory.
- **Visuals.** The server reads text, not pictures. For every image, and every PDF or deck that came
  back with little text for its size (`text_chars`), open the local file yourself and call
  `import(describe={path, description, summary})` with `path` = `documents/<name>` as `ls` shows it,
  not the local path: every step, actor, box and arrow of a diagram,
  axes, series and values of a chart, rows of a table, in the document's language. Describe what is
  there, never what you infer.
- **Ingest once:** `import(ingest=[every upload id sent])`. Then follow with `ls /<memory>/documents/`
  about every 30 seconds, in the background (a blocking `sleep` is refused), until each file is indexed
  or not read; after 15 minutes stop and say ingestion goes on.
