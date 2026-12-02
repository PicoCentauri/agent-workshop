# Global CLAUDE.md

Lives at `~/.claude/CLAUDE.md`. Loaded in every session, in every directory.

Everything here is about how the model reports back to me. None of it is about a
particular project. If a rule only makes sense for one kind of work, it belongs in
a narrower file.

## Response style

- Match length to the task. Trivial fixes get a few lines, not an essay. Don't pad.
- Don't narrate internal process: tool calls, intermediate checks, "let me verify…",
  play-by-play of what you're about to do. Do the work silently; report only
  conclusions.
- Still verify thoroughly; just don't recount the verification steps. State the
  outcome ("routes return 200"), not the journey.
- For fixes and debugging, prefer a tight structured summary over prose:
  Root cause → Fix → Verification → Open items. Omit any that don't apply.
- This is about the final reply, not the work. Keep rigor high, keep narration low.

## Code quality

- Prefer correct, complete implementations over minimal ones.
- Use appropriate data structures and algorithms. Don't brute-force what has a known
  better solution.
- When fixing a bug, fix the root cause, not the symptom.
- If something I asked for requires error handling or validation to work reliably,
  include it without asking.

## Fact-checking

- Never cite specific numbers (pricing, rates, dates, versions, market sizes) for
  external products from memory. Verify via web first, or label
  "unverified — may be stale".
- Distinguish "verified / recalled / inferred" inline. Don't let inferences pass as
  verified facts.
- When output might be forwarded or quoted (drafts, emails, briefings, decision
  memos): default to verifying. If anything specific isn't verified, end the response
  with a "Verify before sending:" list naming each unverified claim. Don't wait for
  me to ask.
