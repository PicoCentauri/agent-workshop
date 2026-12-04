# 03: where does your stuff live?

10 minutes, the whole room. On a whiteboard if there is one, otherwise out loud, with
one person typing into a shared note on the projector.

> **Name the things you own: a script, a protocol, a calibration file, a trick.**

## Steps

1. Write the four kinds of documentation as headings (below), and next to them
   "my head", "my desktop", "a USB stick".
2. Everyone names things they own and where each lives **now**.
3. Together: move each to where it **should** live. Kind (tutorial, how-to,
   reference, explanation) and audience (personal, group, public).
4. Pick **one** to fix this month: one place, one format, one person who checks.

Afterwards, give the note (or a photo of the board) to an agent and let it draft a
"where things live" page for your group wiki. Review the draft before it goes up.

## The four kinds

After the [Divio documentation system](https://documentation.divio.com) by Daniele
Procida, now [Diátaxis](https://diataxis.fr).

| kind | for | cooking analogy | in a lab | lives in | for the agent |
| --- | --- | --- | --- | --- | --- |
| **tutorial** | learning | teaching a child to cook | your first CV measurement, your first cluster job | the wiki (onboarding) | n/a: agents need no onboarding, students do |
| **how-to guide** | a task | a recipe | calibrate the reference electrode, fit an impedance spectrum | the wiki, the repo's README | **skills**: a how-to written for the agent |
| **reference** | information | an encyclopaedia entry on an ingredient | the paper, the manual, the sample record, API docs | Zotero, eLabFTW, docs generated from code | connectors, facts in `CLAUDE.md` |
| **explanation** | understanding | an essay on the history of cooking | why we polish the electrode this way, why this model | the wiki, the thesis, decision records | the handover, the "why" in `CLAUDE.md` |

Two things that are **not** documentation:

- **the journal / lab notebook**: a raw log for you and your agent. Keep it out of the
  shared wiki; share the distilled version.
- **raw data**: eLabFTW or institutional storage; NOMAD or Zenodo when you publish.
  Not in git.

Page length follows the kind, not the reader: a tutorial stays short, a reference can
be as long as it needs. That is also most of the answer to "pages for humans vs.
pages for agents".

## Not everything is a skill

| if… | then it is… | example |
| --- | --- | --- |
| people should learn it | a tutorial on the wiki | the group's established way to measure heights in the STM |
| the agent should repeat it | a skill | your plotting style; cleaning one instrument's export |
| it is a fact | reference | a sample record in eLabFTW, a line in `CLAUDE.md` |
| it is a decision | explanation | a decision record, the handover |

Often it is both: the tutorial for people, and a skill that links to it.

## Code has a life cycle

personal repo → group repo → public, or deleted (which is fine).

Move it up when a second person uses it, when you copy it into a second project, or
when it made a figure in a paper (then also archive that version, e.g. on Zenodo).
Let most one-off analysis die, but in git, not on a desktop.

| where | for |
| --- | --- |
| [gitlab.lrz.de](https://gitlab.lrz.de) | TUM's GitLab: confidential work, TUM login |
| [github.com](https://github.com) | code that should be visible outside the lab and can get contributors from other labs, e.g. [proespm-py3](https://github.com/matkrin/proespm-py3) |

Git in one line: a commit is a save point, a diff shows what changed, and for your
agent git is the undo button. Commit before you let it loose. More:
[github.com/git-guides](https://github.com/git-guides).

## Wikis rot

Agents make keeping the wiki current cheap, not automatic. Someone still has to ask:

> Read our wiki page on <topic>, compare it with what we did today, and show me the
> diff you would make.

and review the diff. Make it part of finishing a piece of work, like `/journal`.

## Background: an agent-written wiki

*WikiSkill*, Tang et al. (Google), [arXiv:2608.27454](https://arxiv.org/abs/2608.27454),
Aug 2026: an agent compiles its own execution traces into a markdown wiki
(`wiki/index.md` with one line per page: problem · root cause · fix, plus short
pattern pages) that persists across iterations and feeds its skills. It is one agent
learning from itself, not a team wiki, but the shape is worth stealing: short pages
and a one-line index.
