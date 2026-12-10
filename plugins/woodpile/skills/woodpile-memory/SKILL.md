---
name: woodpile-memory
description: The team's work memory (woodpile). Use right after any work done for a client or project (an email or message written or sent, a quote, minutes, a deliverable, a decision, a date or deadline, a new contact, a follow-up asked of someone) to save it at the end of the answer, without being asked; and whenever a question is about a client, a project, its people, decisions, planning, risks or documents.
user-invocable: false
allowed-tools: mcp__plugin_woodpile_woodpile__ls mcp__plugin_woodpile_woodpile__read mcp__plugin_woodpile_woodpile__grep mcp__plugin_woodpile_woodpile__recall mcp__plugin_woodpile_woodpile__reflect mcp__plugin_woodpile_woodpile__query
---

# Working with the team's memory

The `woodpile` MCP server holds the clients' and projects' meetings, documents, client databases and what
teammates recorded. Answers built on it are reused by colleagues: accuracy first.

## Answering

- **Recall, then read.** `recall` finds passages and records with what they are linked to and
  what changed; `reflect` gathers more of them, numbered to cite, for you to synthesize; `query` counts, filters and
  groups database rows (`ls` gives the column names). Before relying on a detail,
  read its source with `read`.
- **Be complete.** Answer every part of the question. Give the rule with its conditions,
  exceptions and edge cases, and the reasons and test results the sources state. A partial answer
  that sounds right is the most common error.
- **Mind dates.** Documents show their date, database rows the date of their export (`as of`),
  and passages marked *written later* come from later documents. When sources disagree, the later
  one usually prevails: give the current state, and say what it replaced only when that matters.
- **Cite** the documents (with date) or record ids you rely on, in a final sources line.
- **Never guess.** Say what the memory does not hold, and correct a question's false premise.
  Records marked *unconfirmed* are proposals, not facts.

## Recording

**Save without being asked.** Users rarely say "remember". After any work for a client or project
(a message sent on Slack or by mail, a quote, minutes, a decision, a kickoff to confirm, a new
contact), write what a teammate would want to know next week, in the same turn, once you have answered:
who, what was done or decided, the next step and its date. Say in a few words what you saved.

What you write is in force at once for everyone who reads the memory it goes to, signed by the user:
record only what the session established, with its source and date, never secrets or unverified claims.

- **The right memory** (`ls /` lists them): team work goes to the shared memory; something personal, to
  the private one (`private: true`); what a restricted memory is for goes there, never in the shared one.

- **Check what exists first** (`ls`, `recall`) and **update rather than duplicate**: `write` to the
  path `ls` shows gives that record a new version.
- **One fact per record**, with its `source` and `date`.
- **A task is a commitment, not a step.** Write one only when it would be missed if nobody did it:
  someone waits for it or must be chased, its day was agreed, it commits money or a contract, it is
  about security or an access, or a client's project needs it. Small steps (push a commit, read your
  own draft again, clean up test data) stay in the account of the work done, even with a day. The steps towards
  one result are one task: look at the open ones first (`recall`), and complete the one on the same
  subject instead of adding another.
- **Anything with a status and an owner is a table row** (backlog, risks, tickets): `write` to
  `tables/<table>.csv` with only the columns that changed; the status takes the team's own value.
- A mistake: `revert` with the write id you got back.

## Before the user leaves

You do not see what they do outside this conversation: a mail you left as a draft, they read it
again and send it themselves, and the memory keeps saying it is to be sent. So when they say goodbye,
or the work is over, and you left them something to do (a draft to send, a document to sign or
publish, a call), **ask in one short question whether it is done**. Save the answer at once: `write` to the
task's record with `status: done` (`dropped` when they gave it up). Never mark it done without their answer,
and ask nothing when nothing is left to them.
