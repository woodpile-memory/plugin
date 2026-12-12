# woodpile for Claude Code

[woodpile](https://woodpile.tech) is the shared work memory of your team's AIs: clients, projects,
people, decisions, commitments and dates, filed automatically from the work you already do with your AI.
No reports to fill in.

This repository holds the woodpile plugin for Claude Code and the Claude app (chat and Cowork).

## Install

In Claude Code:

```
/plugin marketplace add woodpile-memory/plugin
/plugin install woodpile@woodpile
```

Then run `/mcp`, select `plugin:woodpile:woodpile` and sign in with your woodpile account.

For a whole claude.ai organization, an Owner adds the GitHub marketplace `woodpile-memory/plugin`
under **Organization settings → Plugins & skills**, and adds the connector
`https://api.woodpile.tech/mcp` under **Organization settings → Connectors**.

Details, what the plugin sends and how to turn it off: [plugins/woodpile/README.md](plugins/woodpile/README.md).

## What it sends

The plugin talks only to `https://api.woodpile.tech`, with your own sign-in. In Claude Code, it
passes each message, each answer and each session end to your woodpile memory, which keeps what
matters for your work and drops secrets. Nothing else on your machine is read. Disable the plugin
(`/plugin`) or its hooks (`/hooks`) to stop it.

## Support

contact@woodpile.tech. This repository is published from woodpile's main repository: please do not open pull requests.

© TURNK SAS. All rights reserved.
