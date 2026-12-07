# agents at the bench

Material for a two-hour workshop on AI agents for experimental scientists, first
given to an experimental group in the e-conversion cluster (TUM) in December 2026,
written so it can be given again to other groups.

It follows [agents in the lab](https://github.com/PicoCentauri/agentic-ai-workshop),
a one-hour version for a theory group.

| folder | what is in it |
| --- | --- |
| [`talk/`](talk/) | the slides: Typst source, `config.typ` for the audience, PDF |
| [`exercises/`](exercises/) | three hands-on blocks, in the order they run: a plotting skill, a knowledge-base discussion, a handover |
| [`skills/`](skills/) | skills I use and mention, ready to install |
| [`templates/`](templates/) | a starter `CLAUDE.md` for a lab project, my real ones, and a starter repo for a group's skills |
| [`resources.md`](resources.md) | every link and source the slides use |

## The format

One idea runs through all of it: **context is king**. The model is the same for all
of us; what differs is what it knows when it starts. That holds for your agent, for
the next student in the group, and for you in six months. So the workshop is as much
about where a group keeps its knowledge (wiki, git, skills) as about agents.

Every block opens with a divider slide (its number, its topic, how it ends) and is a
short talk that ends either in a discussion or in your own agent. Before each hands-on
I show the tool on my laptop first: the Claude app at the end of block 01, Claude Code
before the plotting skill, a handover before the swap. What the room says is
collected on a whiteboard if there is one, otherwise out loud into a shared note.

| # | block | min | ends with |
| --- | --- | --- | --- |
| 00 | who is in the room, the one idea | 10 | a round: what you use it for, where you are uncomfortable (8 min) |
| 01 | agents: chat or agent, head and body, my setup, open models, the context window, tokens | 17 | a tour of the Claude app on my laptop; a game (if there is time): how many questions until it is wrong in your field? |
| 02 | extending it: CLAUDE.md, skills, connectors, eLabFTW | 11 | your lab notebook as a connector |
| 03 | **your turn: a plotting skill** | 24 | Claude Code on my laptop, then [`exercises/01-plot-skill`](exercises/01-plot-skill) in pairs (18 min) |
| | break | 10 | still building? keep going |
| 04 | **where does what live**: four kinds of documentation, wiki, git, a home for skills | 22 | [`exercises/02-knowledge-base`](exercises/02-knowledge-base): where your stuff lives, mapped together (8 min) |
| 05 | memory and handover | 14 | a handover on my laptop, then [`exercises/03-handover`](exercises/03-handover) (7 min) |
| 06 | agents at the instrument | 5 | a short discussion (3 min) |
| 07 | where it goes wrong | 7 | one rule each (4 min) |

For 90 minutes, set `short: true` and `pause: none` in `talk/config.typ`: no break, and
it drops the game, the artifact stretch and a few slides, and the task slides switch to
their 90-minute lengths.

## What you need

- the Claude desktop app and [Claude Code](https://claude.com/claude-code)
- raw data of your own you would like to plot, and a project folder for the handover
- for exercise 01: Python with numpy and matplotlib (the agent can install them)
- pairs are fine: one working agent per pair is enough

## Giving it to another group

1. Edit `talk/config.typ`: title, team, date, repo, which case studies to show.
2. Swap the examples that do not fit the room (the CLAUDE.md levels, the
   lab-notebook prompt, the exercise data) for ones from their field.
3. `cd talk && typst compile slides.typ`

Needs [Typst](https://typst.app/) and [JetBrains Mono](https://www.jetbrains.com/lp/mono/).

## Questions, and your workflows

Ask me anytime, during the workshop or after, or open an issue here. I am always
interested in what people tried with their agents: what works, what did not, and
workflows I should steal for the next version of this workshop.

## Disclosure

Like last time, Claude wrote this repository: the agenda, the slides and their
layout, the exercises, the synthetic data, the new skills, and this README.

My contribution was a braindump, my last workshop, a colleague's deck, a podcast
transcript, a keynote slide with two cartoon heads, my journals and prompts from
the last three months, my own `CLAUDE.md` files and skills, reviews of the slides by
our team lead and by a colleague who knows open models, and several rounds of "no,
not like that". The `journal` and `wiki` skills are mine, from before.

The talk argues that you should be able to check what an agent produced, so the
sources, the prompts' results and the history are all here. Check them.

## Licence

Do what you like with the text, code and data. The two memes in `talk/img/` are not
mine to license.
