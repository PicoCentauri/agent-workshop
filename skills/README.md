# skills

Skills I use and mention in the workshop. A skill is a folder with a `SKILL.md`:
a name, a description that decides when it loads, and instructions. Scripts and
style files can sit next to it.

| skill | what | status |
| --- | --- | --- |
| [`sci-plot`](sci-plot) | figures in a house style: `.mplstyle`, helpers, the rules | written for this workshop; reference solution for exercise 01 |
| [`handover`](handover) | writes `HANDOVER.md`: tl;dr for humans, the rest for their agent | written for this workshop |
| [`journal`](journal) | appends a dated entry to `journal/YYYY-MM-DD.md` in the current project | what I use, unchanged |
| [`wiki`](wiki) | read/write a Confluence wiki (our group uses TUM's collab) via the bundled `wiki` script | what I use, with my space, page ids and username replaced by placeholders |

Linked, not copied:

| | where |
| --- | --- |
| `hpc`, `gpu-node`: SLURM submit / status / sync / fetch, interactive GPU nodes | [github.com/PicoCentauri/hpc-tools](https://github.com/PicoCentauri/hpc-tools) |
| `zotero`: your Zotero library as searchable context | [github.com/54yyyu/zotero-mcp](https://github.com/54yyyu/zotero-mcp) (MCP server) |

## For your group

These are my personal skills, copied here for the workshop. For a group, keep the
skills everyone's agents use in **one repository** on GitHub or GitLab, installable
as a Claude Code plugin marketplace. A starter is in
[`templates/group-skills`](../templates/group-skills).

Not everything is a skill: if people should learn it, it is a tutorial on the wiki,
and a skill can link to it.

## Installing

**Claude Code:** copy (or symlink) the folder to `~/.claude/skills/<name>/` for all
your projects, or to `.claude/skills/<name>/` inside one project. New sessions
pick it up. Skills with `user-invocable: true` also work as `/<name>`.

```bash
cp -r skills/sci-plot ~/.claude/skills/
```

**claude.ai / desktop:** zip the folder (the zip must contain the folder, with
`SKILL.md` inside) and upload it in the settings. On the Team plan, custom skills
must be allowed by your organisation's admin first.

## Writing your own

Do not copy these. A skill you did not write is a skill you will not maintain.
Write it the cheap way: every time you correct the same thing twice, add the
correction. The `description` matters most: write it like the search query you
would type when you need the skill.
