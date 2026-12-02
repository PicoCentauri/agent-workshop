Write HANDOVER.md for a colleague who has never seen this project and who will
continue it with their own AI agent.

Structure:

1. `## tl;dr`: at most five lines a human reads in 30 seconds: what this is, where
   it stands, the one thing they must know before touching it, who to ask.
2. `## for the agent`: as long as it needs to be:
   - goal: what "done" means
   - current state: what works, what is half-done, what is broken
   - decisions and why, including the options we rejected
   - dead ends: what was tried and failed, so nobody tries it again
   - file map: where the raw data, scripts, results and figures live
   - how to verify the main result from scratch
   - open questions, ordered by how much they block

Rules:

- Only write claims you can point to a file, a log, a commit or this conversation
  for. Mark everything else as "unverified".
- Name files with their real paths. No secrets, tokens or passwords.
- Do not tidy up the story: failures and uncertainty are the useful part.
- Plain markdown, no decoration.
