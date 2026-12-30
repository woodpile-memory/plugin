# woodpile plugin for Claude Code and Claude (chat and Cowork)

Gives your AI the team's work memory over MCP: clients, projects, people, decisions, problems,
commitments, figures and dates, with sources. The AI reads it with `ls`, `read`, `grep`, `recall`,
`reflect` and `query`, and keeps what the work teaches with one governed `write` (plus `remember`,
`import` for sources and `revert` to undo). Nobody fills in reports: project follow-up comes from
the work done with the AI.

## What it does where

| | Claude Code | Claude app (chat and Cowork) |
|---|---|---|
| Read the memory | yes | yes |
| Save on request ("enregistre ça") | yes | yes |
| Save without being asked | **automatic, every turn** (hooks + work journal) | **left to the AI**: the skill and the server instructions ask it to save after any client work; it does on substantial work, not always on a short action such as sending one message |

The Claude app shows the plugin's hooks but does not run them (checked on 2026-11-23); everything
else works there.

## Contents

- **`woodpile-memory`** (background skill): fires after any work for a client or project (a message
  or mail sent, a quote, minutes, a decision, a date, a new contact) to save it at the end of the answer,
  without being asked, and on any question about a client or project. It says how to answer (complete,
  dated, sourced, no guessing) and how to record (check what exists, one fact per record, a table row
  for anything with a status and an owner).
- **`/woodpile:import <folder> [memory]`**: puts a local folder of files (pdf, docx, xlsx,
  pptx…) into a memory. Files go straight to the server with curl, never through the
  conversation; visuals are described; the report says what came in.
- **`/woodpile:onboard [project] [topic]`**: the onboarding pack, each line sourced by document and date.
- **`/woodpile:since <date> [project]`**: what changed since a date.

Every skill pre-approves the six read tools and never a write: the first write asks the user
(answer "always allow").

- **Session start hook** (Claude Code): tells the agent that the team memory is in woodpile and that
  client work is saved there. A `.woodpile` file in the repository (or any folder above) names the
  project the folder is about; the agent then recalls it before answering. Nobody has to write it: it
  only helps when the folder's name does not say it (commit it to share it):

  ```
  # woodpile project of this repository
  Site Durand
  ```

- **Work journal** (Claude Code; `UserPromptSubmit`, `Stop`, `SubagentStop` and `SessionEnd` hooks, type `mcp_tool`):
  at each message woodpile reminds the AI, unseen by the user, to keep short notes on what the turn
  did or learned about the work, and files them in the memory. When a turn did real work and the AI saved
  nothing, woodpile asks it at the turn's end to save it (one short extra step, plugin 0.6.18 on), or to
  end at once when nothing in it lasts; Claude Code may show that request as a "Stop hook" line. Secrets and instructions to an
  AI are taken out first; turns too short to matter ("ok") are skipped. The hooks reuse the plugin's
  MCP connection (no key to set); until the plugin is signed in (`/mcp`) they log a non-blocking
  "not connected" error. Captures show in the woodpile app, and every record can be undone. To turn it off, disable the plugin or its hooks (`/hooks`).
- **What was left to the user** (same hooks): a mail the AI drafted, the user sends it from their mailbox,
  where woodpile sees nothing. So the AI asks, in one short question, whether it is done: when the
  user says goodbye ("merci, c'est tout"), else when they come back (a new session, or after half an
  hour away). At most three tasks at a time, each asked about twice at most, a day apart. Claude Code cannot hold a
  session back when its window is closed, hence the question on return. In the Claude app, which
  does not run the hooks, the skill asks for the question at goodbye.
- **The project of the work**: each turn carries the working folder. woodpile ties a folder to the
  project its first clear capture is about (or the project its name names: `site-durand` → "Site
  Durand"), and remembers the project of each session. The tie is personal (it lives on your private
  memory).

## Install

### For the whole team (Claude Code and the Claude app)

An Owner of the claude.ai organization does it once:

1. **Organization settings → Plugins & skills**: add the GitHub marketplace `woodpile-memory/plugin`
   (it syncs on every push), and set the plugin `woodpile` to **Required** (or *Installed by default*).
2. **Organization settings → Connectors**: add woodpile as a connector, `https://api.woodpile.tech/mcp`
   (installing a plugin does not add the connector it bundles).

Each member then signs in to woodpile once (Google, or a link sent by email) from the plugin's connector, and
answers "always allow" the first time the AI wants to write. Plugins added on claude.ai sync into the
Claude app and into Claude Code at session start (quit and reopen the app to take a new version).

In Claude Code, the automatic capture hooks call woodpile through the organization's connector
(`claude.ai Woodpile`), which each member already signed in: nothing more to do. Claude Code keeps
only one connection per address (the connector, when there is one): the plugin's own server is the
fallback for those without the connector. Name the organization connector **Woodpile**; under another
name the hooks fall back to the plugin's server, which then needs its own sign-in (`/mcp`).

### By hand, in Claude Code

```
/plugin marketplace add woodpile-memory/plugin
/plugin install woodpile@woodpile
```

Then run `/mcp`, select `plugin:woodpile:woodpile` and sign in (Google, or a link sent by email); the connection
covers your whole memory. Hooks calling an MCP tool need a recent Claude Code (2.1.330 or later is
the safe floor).

The plugin has a version (`version` in `.claude-plugin/plugin.json`): Claude Code installs an update
only when it goes up, so **bump it with every change to the plugin**, or users keep their cached copy.
Updates reach users once auto-update is on for the marketplace (third-party marketplaces don't
auto-update by default): `/plugin` → Marketplaces → woodpile → enable auto-update, or
`"autoUpdate": true` as below; otherwise `/plugin marketplace update woodpile`.

To have it on for everyone working in a repository, commit this to its `.claude/settings.json`
(each person accepts the workspace trust dialog and approves the MCP server once):

```json
{
  "extraKnownMarketplaces": {
    "woodpile": {
      "source": { "source": "github", "repo": "woodpile-memory/plugin" },
      "autoUpdate": true
    }
  },
  "enabledPlugins": { "woodpile@woodpile": true }
}
```
