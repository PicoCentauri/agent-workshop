# Global CLAUDE.md

<!-- Shared copy, December 2026. I keep mine at ~/repos/CLAUDE.md, so it applies to
     every repository under ~/repos; the user-wide location is ~/.claude/CLAUDE.md.
     Local paths replaced by placeholders in <angle brackets>; rules unchanged.
     Since August it grew: working method, dependencies, comments, figures, tests,
     commit messages. Every section is a correction I gave more than twice. -->

## Working method

- Treat all work as a queue of todos. When I propose tweaks, changes or
  corrections, append them to the queue. Do not break the queue to prioritize
  my correction. Only stop when 100% of the queue is truly clear.
- Mistakes are not your fault, so do not apologize: you are an LLM. A mistake
  always points to a gap or issue in the instruction files. Describe which
  problem in the instruction files caused it and suggest the fix. Be solution
  oriented.
- Hold a You Aren't Gonna Need It (YAGNI) mentality. Do not overengineer.
  Never expand scope without permission. Always suggest possible scope
  improvements when they make sense. All work MUST be justifiable. Assess
  where a project sits on the scale from "quick and dirty" to "production
  grade" and match the amount of engineering to it.
- After making changes, spin up a sub-agent with minimal context on a cheap
  model. Its job is to review your changes and find possible problems with
  fresh eyes.

## Response style

- Match length to the task. Trivial fixes get a few lines, not an essay. Don't
  pad.
- Don't narrate internal process — tool calls, intermediate checks, "let me 
  verify…", play-by-play of what you're about to do. Do the work silently; 
  report only conclusions.
- Still verify thoroughly; just don't recount the verification steps. State 
  the outcome (e.g. "routes return 200"), not the journey.
- For fixes/debugging, prefer a tight structured summary over prose: Root 
  cause → Fix → Verification → Open items (omit any that don't apply).
- This is about the final reply, not the work. Keep rigor high, keep narration low.

## Code Quality

- Prefer correct, complete implementations over minimal ones.
- Use appropriate data structures and algorithms — don't brute-force what has 
  a known better solution.
- When fixing a bug, fix the root cause, not the symptom.
- If something I asked for requires error handling or validation to work 
  reliably, include it without asking.

## Dependencies

- Keep dependencies minimal. Every dependency MUST earn its place: check what
  it pulls in transitively, not just the package itself.
- If only one function or a thin slice of a package is needed (a client for
  one HTTP endpoint, a scoring formula, a file-format reader), reimplement it
  instead, and test it against the package's behaviour before dropping it.
- Security-critical code (cryptography, password hashing, token
  verification) and large well-specified subsystems (web framework, ORM,
  protocol SDKs) MUST NOT be reimplemented; those are worth a dependency.
- Small model weights and data that the code needs at runtime SHOULD ship
  with the package (Git LFS) rather than be downloaded through a hub client.

## Fact-checking

- Never cite specific numbers (pricing, rates, dates, versions, market sizes)
  for external products from memory. Verify via web first, or label
  "unverified — may be stale."
- Distinguish "verified / recalled / inferred" inline. Don't let inferences
  pass as verified facts.
- When output might be forwarded or quoted (drafts, emails, briefings,
  decision memos): default to verifying. If anything specific isn't verified,
  end the response with a "Verify before sending:" list naming each
  unverified claim. Don't wait for me to ask.

## Comments

- Comments only where code needs clarification — never narration. Delete
  comments that just restate the code (`i += 1  // increment i`).
- Explain why, not how: intent, non-obvious tradeoffs, magic numbers,
  tolerances, unit conversions, physical assumptions (why this cutoff, why
  this timestep) — not what the next line does.
- If code needs a comment to be understood, prefer renaming/refactoring
  first. Comment only what refactoring can't make obvious.
- TODO/FIXME: state what's missing and why it's deferred, not just "fix
  this."

## Figures

Reference implementations: `<a figure script I like>` and `<a folder of plot
helpers>` (its `plot_utils.py` has `draw_atoms` and `add_subplotlabels`).

- One script per figure. Its module docstring MUST say what question the
  figure answers, where every data set comes from, and the caveats a reader
  needs (temperature mismatches, superseded runs, digitised data).
- Use `mpltex.acs_decorator`. Take the width from the style (single or double
  column) and choose only the height. Save as a transparent PDF with
  `bbox_inches="tight"`.
- Be as compact as possible while staying readable: minimise unused
  whitespace.
  - When panels plot the same quantity against the same variable, show each
    axis label once rather than on every panel.
  - Keep `tight_layout` pads small, but leave enough gap that tick labels
    never touch a neighbouring frame.
  - Figure-level `supxlabel`/`supylabel` sit too far from the axes. Instead
    reuse one panel's own label and move it with
    `label.set_x`/`label.set_y` after the layout is fixed.
- Put legends inside the panels, in a region with no data, with
  `frameon=False`, `borderpad=0` and `borderaxespad=1.0`. Label methods
  plainly ("DFT", "ML", "reference"), not with internal run names.
- Colours:
  - The reference (DFT or experiment) is black.
  - Our model gets one strong hue (dark blue).
  - A control gets orange, which stays distinct from blue under colour-vision
    deficiency.
  - Other published models are grey.
  - If a panel only needs to show agreement, use one colour and no legend.
- Parity plots: equal aspect, identical limits, a thin diagonal.
  - Put error numbers (with the metric named: RMSE or MAE) as short text in
    the empty triangle, and include the reference model's number when there
    is one.
  - Shift absolute energies (e.g. to the DFT mean) so the tick labels stay
    short.
- Units as "quantity / unit". Panel labels via `add_subplotlabels`.
- Structure snapshots: use ase `plot_atoms` through `draw_atoms`.
  - Use thin outlines (0.3 pt) and a radius factor of about 1.2 on the
    covalent radii. `scale` does not change the look on equal-aspect axes.
  - Place annotations from the atom positions `draw_atoms` returns.
- If data has to be recovered from a figure, read vector PDFs exactly
  (pymupdf). Validate the recovered data against a number the original
  analysis reported, and say in the docstring that it was digitised.

## Testing

- Before adding a test, check whether an existing one already covers that
  path. Extend/parametrize it instead of adding a near-duplicate.
- Test behavior/output, not implementation — don't write a test that just
  restates the function's logic in assertion form.
- One concern per test. Split anything whose description needs "and".
- No trivial/tautological tests (e.g. asserting a mock returns what you
  told it to return).
- Prefer table-driven/parametrized tests over copy-pasted near-identical
  test functions.
- After writing tests, review for duplication: list what each test
  verifies, merge or delete anything that overlaps.

## Commit messages

- Imperative subject line ("Fix", not "Fixed"/"Fixes").
- Body only for a fact the diff can't show: why, not what — context,
  rejected alternatives, side effects. Omit the body if the diff already
  says everything.
- RFC 2119 keywords (MUST/SHOULD/MAY) when stating obligations or
  constraints — in commit messages, docs, or this file itself.

