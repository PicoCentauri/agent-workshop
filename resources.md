# resources

Everything the slides mention, with where it came from, in the order the deck uses it.
The small numbers in the bottom corner of a slide point to the entries here.
Checked December 2026; this field moves monthly, so check again before you rely on any of it.

## the plan you are on

1. Claude Team plan for scientists: https://claude.com/programs/team-plan-for-scientists
2. Connectors and skills on that plan (admins switch them on):
   https://claude.com/docs/claude-science/connectors-and-skills
3. Usage limits on the Team plan (a five-hour session window and a weekly cap, per member):
   https://support.claude.com/en/articles/9267304

## head and body

4. Leonardo da Vinci, *Vitruvian Man* (c. 1490), public domain, photograph via Wikimedia
   Commons: https://commons.wikimedia.org/wiki/File:Da_Vinci_Vitruve_Luc_Viatour.jpg

## open bodies and heads

5. OpenCode, open-source coding agent, any provider or local model: https://opencode.ai
6. Pi, a minimal coding agent (Mario Zechner, now Earendil): https://github.com/earendil-works/pi,
   and the design rationale, "What I learned building an opinionated and minimal coding
   agent" (Nov 2025): https://www.mariozechner.at/posts/2025-11-30-pi-coding-agent/
7. Run models locally: Ollama https://ollama.com · LM Studio https://lmstudio.ai · vLLM https://docs.vllm.ai
8. Open-weight model families on Hugging Face: DeepSeek https://huggingface.co/deepseek-ai ·
   GLM https://huggingface.co/zai-org · Qwen https://huggingface.co/Qwen ·
   Kimi https://huggingface.co/moonshotai
9. Qwen4-35B-A3B, an open-weight model that fits one good GPU (Alibaba, Apache 2.0,
   Dec 2026): https://huggingface.co/Qwen/Qwen4-35B-A3B
10. llmfit, which models fit on your hardware (`uvx llmfit`): https://github.com/AlexsJones/llmfit
    (a first guess: its scores are rough and its default list lags behind new releases)

## comparing models

11. Freakshow FS315 "Handtaschenwaldi" (German podcast, 25 Nov 2026), chapter
    "AI Coding Performance": Ralf Stockmann on DeepSeek V4.1 Flash in OpenCode, Android
    Bench and Artificial Analysis: https://freakshow.fm/fs315-handtaschenwaldi
12. Android Bench 2.0, long agentic coding tasks, pass rate and cost: https://developer.android.com/bench
13. "Jealousy Driven Development", @LukeberryPi on X (18 Aug 2026): the meme on asking a
    second model
14. OpenRouter, one account and API for hundreds of models: https://openrouter.ai
15. Artificial Analysis, leaderboards, open vs. closed, cost: https://artificialanalysis.ai

## the context window

16. Context window sizes on the paid plans, per model (chat, Claude Code, Cowork):
    https://support.claude.com/en/articles/8606394
17. Claude Code's context window and auto-compaction (the 400k default, `/autocompact`):
    https://code.claude.com/docs/en/model-config
18. Ollama's context length and how it depends on GPU memory: https://docs.ollama.com/context-length
19. Context Rot: How Increasing Input Tokens Impacts LLM Performance, K. Hong, A. Troynikov,
    J. Huber, Chroma (July 2025): https://www.trychroma.com/research/context-rot
20. Memory stores some harnesses use between sessions: mem0 https://github.com/mem0ai/mem0 ·
    Honcho https://github.com/plastic-labs/honcho · Hindsight https://github.com/vectorize-io/hindsight
21. "More data beats clever algorithms, but better data beats more data": attributed to
    Peter Norvig and widely quoted; I found no written primary source. Close in spirit:
    A. Halevy, P. Norvig, F. Pereira, The Unreasonable Effectiveness of Data, IEEE
    Intelligent Systems 24(2), 2009
22. Keeping context small in Claude Code (`/clear`, `/compact`, `/context`, subagents,
    CLAUDE.md vs. skills): https://code.claude.com/docs/en/costs

## extending it

23. The three levels of CLAUDE.md, with my real files: [`templates/claude-md`](templates/claude-md);
    a starter for a lab project: [`templates/CLAUDE.experimental.md`](templates/CLAUDE.experimental.md)
24. Gloaguen et al., Evaluating AGENTS.md: Are Repository-Level Context Files Helpful
    for Coding Agents? (ICLR 2026): https://arxiv.org/abs/2602.11988
25. J. L. Lulla et al., On the Impact of AGENTS.md Files on the Efficiency of AI Coding
    Agents (2026): https://arxiv.org/abs/2601.20404
26. Chatlatanagulchai et al., Agent READMEs: An Empirical Study of Context Files for
    Agentic Coding (2025): https://arxiv.org/abs/2511.12884
27. r/ClaudeCode, where people who use Claude Code every day compare notes; a good place
    to keep up. One discussion there, "Most CLAUDE.md files are too generic to change
    anything": "write clean code" changes nothing; the lines that matter are the ones only
    your project knows (exact commands, gotchas, what "done" means). Start from `/init`, then
    cut; add a line when you correct the same thing twice; what must never happen goes in a
    hook or permission rule: https://www.reddit.com/r/ClaudeCode/s/9YiNxK2z3D
28. Not on the slides, often cited for "structure matters": McMillan, Instruction Adherence
    in Coding Agent Configuration Files (2026), https://arxiv.org/abs/2605.10039. It found no
    detectable effect of file size, placement, splitting or conflicts.
29. The skills from the slides (`journal`, `wiki`, `sci-plot`, `handover`): [`skills/`](skills)
30. My HPC tools, a script and the skill that drives it in one repo:
    https://github.com/PicoCentauri/hpc-tools
31. Zotero as context for an agent (MCP server): https://github.com/54yyyu/zotero-mcp
32. eLabFTW documentation, including the REST API: https://doc.elabftw.net
33. elabrmcp, the eLabFTW MCP server the cluster runs behind a registration proxy
    (bring your own API key, profiles read-only / hybrid / full):
    https://github.com/MarvinLuepke/elabR/tree/main/mcp/elabrmcp
34. Atlas, the e-conversion research assistant (papers, PIs, eLabFTW, DataTagger), also
    usable as an MCP connector in Claude: https://atlas.e-conversion.de

## a plotting skill

35. More skills to read and adapt: https://github.com/anthropics/skills (in Claude Code:
    `/plugin marketplace add anthropics/skills`)
36. Okabe & Ito, colour-universal design palette: https://jfly.uni-koeln.de/color/

## where things live

37. The four kinds of documentation (tutorials, how-to guides, reference, explanation):
    the Divio documentation system by Daniele Procida, https://documentation.divio.com,
    continued as Diátaxis, https://diataxis.fr
38. Where raw data goes when you publish: NOMAD https://nomad-lab.eu · Zenodo https://zenodo.org
39. WikiSkill: Compiling Agent Experience into Persistent Knowledge for Skill
    Evolution, Tang et al., arXiv:2608.27454 (Aug 2026): https://arxiv.org/abs/2608.27454
40. Git basics: https://github.com/git-guides
41. TUM's GitLab at the LRZ: https://gitlab.lrz.de
42. The GitHub and GitLab marks on the slides: Simple Icons (CC0), https://simpleicons.org;
    the trademarks belong to GitHub and GitLab
43. proespm-py3, the group's dashboard software: https://github.com/matkrin/proespm-py3
44. A starter repo for a group's skills (Claude Code plugin marketplace):
    [`templates/group-skills`](templates/group-skills); plugin docs:
    https://code.claude.com/docs/en/plugin-marketplaces
45. Not on the slides: a heavier take on a group's shared toolbox, a curated conda-forge
    channel the agent installs from, https://github.com/jan-janssen/conda-forge-contribution
46. Not on the slides: Obsidian, a folder of markdown files as a personal wiki: https://obsidian.md

## memory and handover

47. OpenSpec, spec-driven development for coding agents: https://github.com/Fission-AI/OpenSpec

## instruments

48. Model Hardware Standard, research preview (Anthropic, 27 Aug 2026):
    https://www.anthropic.com/news/model-hardware-standard-research-preview
    (waitlist: https://modelhardwarestandard.com)

## risks and good practice

49. B. Rolauffs, R. Kato, M. L. Hart, C. Raimondo, M. C. Walsh, *Rethinking the
    scientific method in the age of AI*, Nature Reviews Bioengineering (January 2026).
    The basis of a colleague's workshop that the risk slides draw on.
