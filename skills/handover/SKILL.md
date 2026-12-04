---
name: handover
description: Write or update HANDOVER.md so a colleague (and their AI agent) can take over a project, an analysis or an experiment series. Use when the user asks for a handover, hand-off, transfer notes, "write this up for X who takes over", or is leaving/pausing a project.
user-invocable: true
---

# /handover: a file for a colleague and their agent

A handover has two readers. Write for both, in this order:

1. **A human with 30 seconds.** `## tl;dr`, at most five lines: what this is,
   where it stands, the one thing to know before touching it, who to ask.
2. **Their agent, with unlimited patience.** `## for the agent`, as long as needed:
   - **goal**: what "done" means, measurable if possible
   - **current state**: what works / is half-done / is broken, each with evidence
     (file, log, commit)
   - **decisions and why**, including rejected alternatives
   - **dead ends**: what was tried and failed, so nobody repeats it
   - **file map**: raw data (read-only), scripts in run order, results, figures
   - **how to verify the main result** from scratch, with expected output
   - **open questions**, most blocking first
   - **unverified**: claims nobody has checked against data

## Procedure

1. Gather before writing: read `CLAUDE.md`, `journal/` (if present, newest first),
   the README, `git log --oneline -30`, and list the data/results folders. In a chat
   without file access, ask the user for these instead of inventing them.
2. If `HANDOVER.md` exists, update it in place and change the date line; do not
   start over.
3. Draft it. Use real paths. Mark anything you cannot point to evidence for as
   unverified. Keep failures and uncertainty in: they are the useful part.
4. Never include secrets, tokens, passwords, personal data, or unpublished
   collaborator details the user has not cleared. If unsure, ask.
5. Show the user the tl;dr and the list of open questions, and ask whether
   anything is missing before calling it done.

Template: see `exercises/03-handover/HANDOVER.template.md` in the workshop repo,
or use the structure above.
