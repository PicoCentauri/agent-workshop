---
name: journal
description: Append an entry to today's per-project lab notebook at journal/YYYY-MM-DD.md. Use when the user runs /journal, or asks to log/journal/write down what was done today, record a lab notebook entry, or summarize today's session for the record.
user-invocable: true
allowed-tools:
  - Read
  - Write
  - Bash(mkdir *)
  - Bash(date *)
---

# /journal — per-project lab notebook

Arguments passed: `$ARGUMENTS`

Writes to `journal/YYYY-MM-DD.md`, a file **relative to the current working
directory** (the project you're in) — not a global/user-level location.
Each project accumulates its own dated notebook files.

## What goes in an entry

- **No `$ARGUMENTS`**: write the entry body yourself — a concise summary of
  what was actually done in *this session* (changes made, decisions taken,
  results found, open questions). Base it on the real conversation, not a
  generic placeholder. A few sentences to a short paragraph is normal; use
  bullet points inside the entry if there were several distinct threads.
- **`$ARGUMENTS` given**: use that as the substance of the entry (lightly
  cleaned up for grammar/formatting), rather than re-deriving it yourself.
- Either way, also produce a **short title** (a few words) for the H3 heading
  and the top-level bullet — e.g. "Refactored static/dynamic analysis split",
  "Synced trajectories from alex", not "Session update".

## File structure

```markdown
# YYYY-MM-DD — <project name>

- HH:MM — <short title of entry 1>
- HH:MM — <short title of entry 2>

---

### HH:MM — <short title of entry 1>

<entry body>

---

### HH:MM — <short title of entry 2>

<entry body>
```

- `<project name>` is the current working directory's basename.
- Timestamps use the local current time, 24h `HH:MM`.
- The top bullet list is a **regenerated index**, not hand-maintained: it
  always lists every H3 entry in the file so far, in order, each as one
  bullet `HH:MM — title` (pull the time and title straight from each H3
  heading — don't re-derive them).
- Consecutive H3 entries are separated by a `---` horizontal rule. There is
  also a `---` between the bullet list and the first entry.

## Procedure

1. Get today's date (`YYYY-MM-DD`) and current time (`HH:MM`) — use the
   `currentDate` context if present, otherwise `date +%F` / `date +%H:%M`.
2. `mkdir -p journal` in the current working directory if it doesn't exist.
3. Check whether `journal/YYYY-MM-DD.md` exists.
   - **Doesn't exist**: create it fresh with the structure above, containing
     just the one new entry (one bullet, one H3 section, no leading `---`
     before the first entry since there's nothing above it but the bullet
     list — i.e. bullet list, `---`, entry).
   - **Exists**: read it, append a new `---` + H3 section at the bottom for
     the new entry, and rewrite the bullet list at the top to include the
     new entry alongside all existing ones (don't touch the wording of
     existing bullets/entries, just add the new bullet in chronological
     order).
4. Write the file back and confirm to the user in one line what was logged
   and where (e.g. "Logged to journal/2026-07-27.md").

## Notes

- This is additive/idempotent-safe: running `/journal` multiple times in one
  day keeps appending new dated entries, never overwrites previous ones.
- Don't ask the user for confirmation before writing — logging a note is a
  low-stakes, easily-reversible local file edit, not a risky action.
- If the current working directory has no obvious project identity (e.g.
  it's `~` itself), still proceed — just use the directory basename as-is.
