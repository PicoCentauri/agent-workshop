# 03: a team knowledge base

15 minutes, the whole room, one flipchart.

> **What does this group know that is written down nowhere?**

## Questions

1. What got lost the last time someone left?
2. Where does knowledge live today? (heads, Slack, eLabFTW, a USB stick, a folder on
   someone's desktop, collab)
3. Which of it should an agent be able to read? Which should it never see?
4. Who curates it? If the answer is "nobody", then the agent does, and someone reviews.

**Outcome:** one experiment to run for a month: one place, one format, one person who
checks. Write it on the flipchart with a date to look at it again.

## Options we discussed

| where | good | bad |
| --- | --- | --- |
| a git repo of markdown | versioned, greppable, agents read it natively | humans need git |
| an Obsidian vault | markdown with links and a nice UI | syncing and permissions are your problem |
| collab (Confluence) | where humans already look; the [`wiki`](../../skills/wiki) skill reads and writes it | XHTML storage format; pages must stay human-readable, so they are short |
| eLabFTW | right next to the data, structured; the cluster runs an MCP server for it (register once, personal token) | written for lab records, not for prose |
| Claude team projects | shared files and instructions inside Claude | only usable inside Claude |
| an agent-kept wiki | written from the agent's own work, never forgets to update | needs review, or it fills up with noise |

They are not exclusive. The real question is which one is the **source of truth**.

## The tension: pages for humans vs. pages for agents

Human pages are short, curated, and skip the obvious. Agent pages can be long, list
every path and flag, and assume nothing. One proposal to argue about:

- **two layers per page**: a human summary on top, the agent appendix below or linked
- **one `index.md`**: one line per page, so an agent can decide what to open without
  reading everything
- **keep raw agent journals out** of the shared space; share the distilled version

## Background: an agent-written wiki

*WikiSkill: Compiling Agent Experience into Persistent Knowledge for Skill Evolution*,
Tang et al. (Google), [arXiv:2608.27454](https://arxiv.org/abs/2608.27454), Aug 2026.

An agent runs tasks, and a "wiki maintainer" agent compiles the execution traces into
a markdown wiki that persists across iterations:

```
raw/              execution traces, never edited
wiki/index.md     one line per page: problem · root cause · fix
wiki/patterns/    one short page per failure mode or strategy
wiki/logs.md      chronological log
skills/           the skills, each linked to the patterns behind it
```

Skill edits are kept only if they improve a validation score; the wiki is never rolled
back. It reports gains across five benchmarks and several open models.

What it is **not**: a team wiki. It is one agent learning from its own runs. What is
worth stealing: short pages, a one-line index an agent can scan, and a log of what
was tried and rejected.
