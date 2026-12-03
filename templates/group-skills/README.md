# group-skills (starter)

A starter for one repository that holds the skills your group's agents use.
Copy this folder into a new repository on GitHub or TUM's GitLab, rename
`our-group` and `Our Group` in `.claude-plugin/marketplace.json`, and push.

```
.claude-plugin/marketplace.json         the marketplace: lists the plugin(s)
plugins/group-skills/
  .claude-plugin/plugin.json            the plugin
  skills/<name>/SKILL.md                one folder per skill
```

## Install (each person, once)

In Claude Code (2.1.275 or later), one step:

```
/plugin install group-skills --marketplace <owner>/<repo>
```

Older versions, or a GitLab repository, in two steps:

```
/plugin marketplace add <owner>/<repo>            # a GitHub repo
/plugin marketplace add <git URL ending in .git>  # e.g. GitLab
```

then install `group-skills` from the `/plugin` panel. Without the plugin
system, copying a skill folder to `~/.claude/skills/` works too. For the
Claude desktop app or claude.ai, zip a skill folder and upload it in the
settings (if your organisation allows custom skills), or ask your admin to
add it for everyone.

## Rules of thumb

- **Not everything is a skill.** If people should learn it, it is a tutorial
  on the wiki. A skill can link to it.
- **A tool and its skill belong together.** If a skill drives a script, keep
  both in the same repository (like
  [hpc-tools](https://github.com/PicoCentauri/hpc-tools)).
- **Review a skill like code.** It runs with the permissions of whoever uses it.
- **One owner per skill.** Whoever changes the procedure updates the skill.
