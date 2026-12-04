# resources

Everything the slides mention, with where it came from. Checked December 2026;
this field moves monthly, so check again before you rely on any of it.

## the plan you are on

- Claude Team plan for scientists: https://claude.com/programs/team-plan-for-scientists
- Connectors and skills on that plan (admins switch them on):
  https://claude.com/docs/claude-science/connectors-and-skills

## open bodies and heads

- OpenCode, open-source coding agent, any provider or local model: https://opencode.ai
- Pi, a minimal coding agent (Mario Zechner, now Earendil): https://github.com/earendil-works/pi,
  and the design rationale: https://www.mariozechner.at/posts/2025-11-30-pi-coding-agent/
- Run models locally: Ollama https://ollama.com · LM Studio https://lmstudio.ai · vLLM https://docs.vllm.ai
- llmfit, which models fit on your hardware (`uvx llmfit`): https://github.com/AlexsJones/llmfit

## comparing models

- Artificial Analysis, leaderboards, open vs. closed, cost: https://artificialanalysis.ai
- OpenRouter, one account and API for hundreds of models: https://openrouter.ai
- "Jealousy Driven Development", @LukeberryPi on X (18 Aug 2026): the meme on asking a
  second model
- Android Bench 2.0, long agentic coding tasks, pass rate and cost: https://developer.android.com/bench
- Freakshow FS315 "Handtaschenwaldi" (German podcast, 25 Nov 2026), chapter
  "AI Coding Performance": Ralf Stockmann on DeepSeek V4.1 Flash in OpenCode, Android
  Bench and Artificial Analysis: https://freakshow.fm/fs315-handtaschenwaldi

## where things live

- The four kinds of documentation (tutorials, how-to guides, reference, explanation):
  the Divio documentation system by Daniele Procida, https://documentation.divio.com,
  continued as Diátaxis, https://diataxis.fr
- Git basics: https://github.com/git-guides
- My HPC tools, a script and the skill that drives it in one repo:
  https://github.com/PicoCentauri/hpc-tools
- Zotero as context for an agent (MCP server): https://github.com/54yyyu/zotero-mcp
- TUM's GitLab at the LRZ: https://gitlab.lrz.de
- The GitHub and GitLab marks on the slides: Simple Icons (CC0), https://simpleicons.org;
  the trademarks belong to GitHub and GitLab
- proespm-py3, the group's dashboard software: https://github.com/matkrin/proespm-py3
- A heavier take on a group's shared toolbox: a curated conda-forge channel the agent
  installs from, https://github.com/jan-janssen/conda-forge-contribution
- A starter repo for a group's skills (Claude Code plugin marketplace):
  [`templates/group-skills`](templates/group-skills); plugin docs:
  https://code.claude.com/docs/en/plugin-marketplaces

## working with context

- Context window sizes on the paid plans, per model (chat, Claude Code, Cowork):
  https://support.claude.com/en/articles/8606394
- Claude Code's context window and auto-compaction (the 400k default, `/autocompact`):
  https://code.claude.com/docs/en/model-config ; keeping context small (`/clear`,
  `/compact`, `/context`, subagents, CLAUDE.md vs. skills): https://code.claude.com/docs/en/costs
- Context Rot: How Increasing Input Tokens Impacts LLM Performance, K. Hong, A. Troynikov,
  J. Huber, Chroma (July 2025): https://www.trychroma.com/research/context-rot
- Usage limits on the Team plan (a five-hour session window and a weekly cap, per member):
  https://support.claude.com/en/articles/9267304
- Ollama's context length and how it depends on GPU memory: https://docs.ollama.com/context-length
- OpenSpec, spec-driven development for coding agents: https://github.com/Fission-AI/OpenSpec
- The three levels of CLAUDE.md, with my real files: [`templates/claude-md`](templates/claude-md)
- More skills to read and adapt: https://github.com/anthropics/skills (in Claude Code:
  `/plugin marketplace add anthropics/skills`), and [`skills/`](skills) in this repo

## instruments

- Model Hardware Standard, research preview (Anthropic, 27 Aug 2026):
  https://www.anthropic.com/news/model-hardware-standard-research-preview
  (waitlist: https://modelhardwarestandard.com)
- eLabFTW documentation, including the REST API: https://doc.elabftw.net
- elabrmcp, the eLabFTW MCP server the cluster runs behind a registration proxy
  (bring your own API key, profiles read-only / hybrid / full):
  https://github.com/MarvinLuepke/elabR/tree/main/mcp/elabrmcp
- Atlas, the e-conversion research assistant (papers, PIs, eLabFTW, DataTagger), also
  usable as an MCP connector in Claude: https://atlas.e-conversion.de

## knowledge bases

- WikiSkill: Compiling Agent Experience into Persistent Knowledge for Skill
  Evolution, Tang et al., arXiv:2608.27454 (Aug 2026): https://arxiv.org/abs/2608.27454
- Obsidian: https://obsidian.md

## figures

- Leonardo da Vinci, *Vitruvian Man* (c. 1490), public domain, photograph via Wikimedia
  Commons: https://commons.wikimedia.org/wiki/File:Da_Vinci_Vitruve_Luc_Viatour.jpg

- Okabe & Ito, colour-universal design palette: https://jfly.uni-koeln.de/color/

## risks and good practice

- B. Rolauffs, R. Kato, M. L. Hart, C. Raimondo, M. C. Walsh, *Rethinking the
  scientific method in the age of AI*, Nature Reviews Bioengineering (January 2026).
  The basis of a colleague's workshop that the risk slides draw on.
