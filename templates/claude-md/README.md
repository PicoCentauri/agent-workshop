# claude-md

The three context files the talks quote, cleaned up for sharing. Updated December 2026.

They are real files I use, with project-specific details (unpublished capabilities,
collaborator names, internal paths) replaced by placeholders in `ANGLE_BRACKETS`.
The rules themselves are unchanged.

| file | scope | loaded |
| --- | --- | --- |
| `CLAUDE.global.md` | how it works with me, codes, comments, plots, tests | always (`~/.claude/CLAUDE.md`; mine sits in `~/repos/CLAUDE.md`) |
| `CLAUDE.proposals.md` | how it writes in my field | in any proposal directory |
| `CLAUDE.msca-part-b1.md` | one specific grant application | in that one directory |

They stack, and the narrow file wins.

## How to use these

Do not copy them. They will not fit your work, and a context file you did not write
is a context file you will not maintain.

Write your own the cheap way instead: every time you correct the same thing twice,
put the correction in a file. After a month you have one of these. Mine took about
that long and they are still wrong in places.

Three things I would keep from the pattern:

1. **The global file started with tone and honesty**: stop it narrating its own
   effort, make it distinguish what it verified from what it recalled. Since then
   it grew a section for every kind of work I repeat: figures, tests, comments.
2. **The domain file is a list of review comments you got tired of receiving.**
   Mine is short sentences, active voice, no em-dashes, lead with the gap. Yours
   will be different.
3. **The task file is mostly prohibitions.** Naming what the model must *not* touch
   (my `.bib`, my in-progress edits, structural decisions) has saved me more time
   than any instruction about what it should do.
