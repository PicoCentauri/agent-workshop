---
name: wiki
description: Read, search, create and edit pages on the research group wiki (Confluence space <SPACE> on <WIKI_HOST>) with the `wiki` command. Use when the user mentions the group wiki, collab, Confluence, or asks to look something up on, write up something for, or update a page on the wiki.
user-invocable: true
allowed-tools:
  - Read
  - Bash(wiki whoami*)
  - Bash(wiki search *)
  - Bash(wiki get *)
  - Bash(wiki children *)
---

<!--
  Shared version of the skill I use for our group space on TUM's collab
  (collab.dvb.bayern). Replace the placeholders:
    <WIKI_HOST>   e.g. collab.dvb.bayern   (also WIKI_BASE in the `wiki` script)
    <SPACE>       your space key
    <START_PAGE>  numeric id of the space's start page
    <USERNAME>    your login
  Install: copy `wiki` (next to this file) onto your PATH, e.g. ~/.local/bin/wiki.
  Reads are pre-approved in allowed-tools above; every write goes through you.
-->

# Group wiki

The wiki is the space **<SPACE>** on https://<WIKI_HOST>/spaces/<SPACE>
(start page id `<START_PAGE>`). It runs self-hosted Confluence Data Center, so
a cloud Atlassian connector cannot reach it; use the `wiki` command (bash +
curl + jq, REST API v1). Run `wiki` with no arguments for usage.

| Command | Does |
|---|---|
| `wiki whoami` | check the token |
| `wiki search '<CQL>' [limit]` | id, space, type, title, URL as TSV |
| `wiki get <id>` | body (storage XHTML) to stdout; `# title \| id \| space \| vN \| parent \| url` to stderr |
| `wiki children <id>` | direct child pages (in page-tree order) |
| `wiki move <id> above\|below\|append <target-id>` | reorder in the page tree (`above`/`below` a sibling); `append` makes it the last child of target, i.e. changes the parent. Needs approval like any write |
| `wiki create <space> <title> <file> [parent-id]` | new page, prints URL |
| `wiki update <id> <file> <base-version> [title]` | replace body, prints URL |
| `wiki api <METHOD> <path> [json-file]` | anything else (attachments, labels, comments) |

Useful CQL: `space=<SPACE> and type=page order by lastmodified desc`,
`space=<SPACE> and text~"slurm"`, `space=<SPACE> and title~"onboarding"`.

## Rules

- Reading is free. **Every create, update or `api` call that writes MUST be
  shown to the user and approved in chat first.** The wiki is shared with
  the whole group. Show the new page text (or a diff for an edit) and the
  target page/parent.
- Edits go out under the user's own account (`<USERNAME>`); nothing marks
  them as written by Claude unless the text says so.
- Pages are for humans first: keep them short and readable. Put a short summary
  on top; long agent-oriented detail goes in a clearly marked section at the end
  or on a linked child page.
- Keep scratch files in the session scratchpad, not the project.

## Editing a page

1. `wiki get <id> > $SCRATCH/page.xhtml 2> $SCRATCH/page.meta` (absolute
   scratchpad path; keep a copy as `page.orig.xhtml`) and note `vN` from
   `page.meta`.
2. Edit `page.xhtml` in place; keep existing `ac:` macros and their
   `ac:macro-id`s untouched unless the change is about them.
3. Show the user `diff` of old vs. new and get approval.
4. `wiki update <id> page.xhtml <N>` with the version from step 1. An HTTP 409
   means someone edited the page in the meantime: re-get, merge, re-confirm.
   Never just bump the version to force it through.

New pages go under the start page (or the parent the user names); titles MUST
be unique within the space.

## Storage format

Bodies are XHTML, not Markdown. Escape `&`, `<`, `>` in text.

```xml
<h2>Heading</h2>
<p>Text with <strong>bold</strong>, <em>italic</em>, <code>inline code</code>,
  <a href="https://example.org">external link</a>.</p>
<ul><li><p>bullet</p></li></ul>
<table><tbody><tr><th>A</th><th>B</th></tr><tr><td>1</td><td>2</td></tr></tbody></table>

<!-- link to another wiki page / mention a user -->
<ac:link><ri:page ri:content-title="Other page title"/></ac:link>
<ac:link><ri:user ri:username="<USERNAME>"/></ac:link>

<!-- code block -->
<ac:structured-macro ac:name="code">
  <ac:parameter ac:name="language">bash</ac:parameter>
  <ac:plain-text-body><![CDATA[sbatch job.sh]]></ac:plain-text-body>
</ac:structured-macro>

<!-- info / note / warning / tip panel -->
<ac:structured-macro ac:name="info">
  <ac:rich-text-body><p>Panel text</p></ac:rich-text-body>
</ac:structured-macro>

<!-- table of contents -->
<ac:structured-macro ac:name="toc"/>
```

## Troubleshooting

- `HTTP 401`, `HTTP 302` or "non-JSON response": the token expired or was
  revoked. The user creates a new personal access token in their Confluence
  profile settings and stores it themselves (never handle the token in chat):
  `security add-generic-password -a "$USER" -s <WIKI_HOST> -w -U`
- `HTTP 400` on create/update: usually malformed XHTML (unclosed tag, bare `&`).
