// agents at the bench — 2 h workshop for an experimental group
// compile:  typst compile slides.typ
// fonts:    JetBrains Mono  (https://www.jetbrains.com/lp/mono/)
// audience, date and the 90-minute cut live in config.typ.

#import "config.typ": cfg
#import "theme.typ": *

#show: setup.with(cfg)

// slides wrapped in opt[...] disappear in the 90-minute version
#let opt(body) = if not cfg.short { body }


// ── title ─────────────────────────────────────────────────────────────

#page(footer: none)[
  #v(1.1cm)
  #text(size: 10pt, fill: muted, raw(cfg.shell + " ./workshop --start"))
  #v(0.95cm)
  #text(size: 31pt, fill: accent, weight: "bold")[#cfg.title]
  #v(0.75cm)
  #block(fill: panel, inset: (x: 16pt, y: 14pt), radius: 2pt, width: 88%)[
    #set text(size: 14pt)
    #text(fill: accent)[>] here is a folder of raw data, my prof's opinions on figures,
    and a project i take over from a colleague next week.
    #v(0.4em)
    #text(fill: accent)[> help.]
  ]
  #v(0.85cm)
  #line(length: 6.5cm, stroke: 0.6pt + dim)
  #v(0.15cm)
  #text(size: 11pt, fill: muted)[#cfg.speaker #h(0.6em)\/\/#h(0.6em) #cfg.team #h(0.6em)\/\/#h(0.6em) #cfg.date]
]

// ── the meme, full bleed ──────────────────────────────────────────────

#page(footer: none, margin: 0pt)[
  #block(width: 100%, height: 100%, clip: true)[
    #place(top + left, image("img/shoulder-meme-wide.jpg", width: 100%, height: 100%, fit: "cover"))
    #place(top + left, dx: 424pt, dy: -39pt)[#sparkle(209pt)]
    #place(bottom + left)[
      #block(fill: rgb("#1e1a17e8"), inset: (x: 1.9cm, y: 15pt), width: 100%)[
        #text(size: 17pt)[do you feel like doing a breakthrough?]
        #h(1em)
        #text(size: 10pt, fill: muted)[state-of-the-art prompting techniques]
      ]
    ]
  ]
]

// ── outline + the deal ────────────────────────────────────────────────

#slide[
  #head[outline]
  #v(0.15cm)
  #set text(size: 14pt)
  #grid(
    columns: (2.4em, 1fr),
    row-gutter: 0.78em,
    text(fill: accent)[01.], [head and body: what an agent is],
    text(fill: accent)[02.], [extending it: context, skills, servers, artifacts],
    text(fill: accent)[03.], [agents at the instrument],
    text(fill: accent)[04.], [your turn: a plotting skill],
    text(fill: accent)[05.], [memory and handover],
    text(fill: accent)[06.], [the team knowledge base #text(fill: muted)[— your question]],
    text(fill: accent)[07.], [where it goes wrong],
  )
  #v(0.45cm)
  #rule()
  #v(0.3cm)
  #note[about 45 minutes me, 75 minutes you. every block ends on the flipchart or in your own agent.\
  this is how i work, and how people i know work. not best practice: there is none yet.\
  the field moves monthly, and so do my opinions. interrupt me.]
]

// ── intro round ───────────────────────────────────────────────────────

#task(
  "00. who is in the room — 10 minutes",
  [> one sticky note per question. one line each.],
  b([what are you clauding?], sub: [the thing you actually used it for this week], size: 14pt),
  b([where are you uncomfortable?], sub: [what you would not let it touch, or would not tell it], size: 14pt),
  b([what do you want to learn today?], size: 14pt),
  b([what did you discover recently?], sub: [a trick, a failure, a surprise], size: 14pt),
  ends: [four columns on the flipchart. we come back to them at the end.],
)


// ══ 01. head and body ═════════════════════════════════════════════════

#slide(section: "01. chat or agent")[
  #v(0.3cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.2cm,
    {
      text(size: 17pt, fill: accent)[the chat]
      v(0.15em)
      text(size: 10pt, fill: muted)[you carry everything in and out]
      v(0.6em)
      b([copy in the data, copy out the code], size: 12.5pt)
      b([paste the error, paste the fix], size: 12.5pt)
      b([great for reading papers and writing a brief], size: 12.5pt)
    },
    {
      text(size: 17pt, fill: accent)[the agent]
      v(0.15em)
      text(size: 10pt, fill: muted)[it walks over to the data itself]
      v(0.6em)
      b([reads the folder, runs the script], size: 12.5pt)
      b([looks at its own plot, fixes it], size: 12.5pt)
      b([the tedious one-off you keep postponing], size: 12.5pt)
    },
  )
  #v(0.35cm)
  #prompt([live: same question, same folder of raw files. once in the chat, once in claude code.], size: 12pt)
  #v(0.2cm)
  #note[my default loop: the chat writes the markdown brief, the agent executes it. more on my setup in a minute.]
]

#slide(section: "01. head and body")[
  #v(0.1cm)
  #grid(
    columns: (1fr, 7.2cm, 1fr),
    gutter: 0.6cm,
    align: horizon,
    {
      text(size: 19pt, fill: accent)[the head]
      v(0.1em)
      text(size: 10pt, fill: muted)[the language model]
      v(0.6em)
      b([predicts the next token], size: 12pt)
      b([has read most of the internet], size: 12pt)
      b([no hands, no memory of yesterday], size: 12pt)
    },
    stack(spacing: 0.15cm,
      image("img/vitruvian.png", width: 7.2cm),
      align(center, text(size: 7pt, fill: dim)[leonardo da vinci, vitruvian man, c. 1490])),
    {
      text(size: 19pt, fill: accent)[the body]
      v(0.1em)
      text(size: 10pt, fill: muted)[the harness]
      v(0.6em)
      b([files, shell, web, your tools], size: 12pt)
      b([the loop: plan, act, look, repeat], size: 12pt)
      b([permissions: what it may touch], size: 12pt)
    },
  )
  #v(0.3cm)
  #rule()
  #v(0.3cm)
  #note[same head, different body, different animal. most of today is about the body.]
]

#slide(section: "01. my setup, in one slide")[
  #v(0.1cm)
  #table-panel(
    keyw: 9.5em, size: 12pt,
    text(fill: accent)[phone], [the claude app. thinking out loud, planning, the brief. on the train, on a walk],
    text(fill: accent)[desktop app], [reading papers, research, longer briefs, artifacts],
    text(fill: accent)[claude code], [the work: in the repo, on the compute cluster, in the proposal folder],
    text(fill: accent)[context], [CLAUDE.md, skills, the journal #text(fill: muted)[— blocks 02 and 05]],
    text(fill: accent)[model], [the newest opus, effort on high. i change the prompt far more often than the model],
  )
  #v(0.45cm)
  #b([the brief is a markdown file], sub: [so it survives the move from phone to laptop, and from chat to agent], size: 13pt)
  #b([one unit of work per session, then /journal], sub: [the next session reads it first], size: 13pt)
]

#slide(section: "01. what is already on your plan")[
  #v(0.05cm)
  #table-panel(
    keyw: 8.4em, size: 11.5pt,
    text(fill: accent)[chat], [questions, papers, turning a vague idea into a brief],
    text(fill: accent)[projects], [a chat with standing files and instructions. shareable in the team],
    text(fill: accent)[artifacts], [a page instead of an answer: a plot you can hover, a tracker],
    text(fill: accent)[connectors], [mcp servers: your literature, your lab notebook, your databases],
    text(fill: accent)[skills], [recipes it loads when relevant. markdown, sometimes code],
    text(fill: accent)[claude science], [research connectors and skills, made for this plan #text(fill: muted)[(beta)]],
    text(fill: accent)[cowork], [the agent on your desktop, for files that are not code],
    text(fill: accent)[claude code], [the agent in a terminal. most of my work happens here],
  )
  #v(0.35cm)
  #note(size: 11pt)[the team plan for scientists includes all of it. an admin switches featured connectors and skills\
  on or off for the whole team. a connector that needs a login: each of you signs in with your own account.\
  your own skills: you add them in your own app, if the team allows it. admins can add a skill for everyone.]
]

#slide(section: "01. swap the head, swap the body")[
  #v(0.2cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.0cm,
    {
      text(size: 15pt, fill: accent)[open bodies]
      v(0.5em)
      b([opencode], sub: [any provider, any local model], size: 12.5pt)
      b([pi], sub: [minimal on purpose: four tools, a tiny system prompt], size: 12.5pt)
    },
    {
      text(size: 15pt, fill: accent)[open-weight heads]
      v(0.5em)
      b([deepseek v4.x · glm-5.3 · qwen · kimi], sub: [mostly from china, mostly very good], size: 12.5pt)
      b([ollama · lm studio · vllm], sub: [on a laptop, a workstation, a university gpu], size: 12.5pt)
    },
  )
  #v(0.2cm)
  #rule()
  #v(0.3cm)
  #b([your data never leaves the building], sub: [unpublished results, industry partners, anything under an nda], size: 13pt)
  #b([the weights do not change under you], sub: [a pinned model is a reproducible method. a cloud model is updated whenever], size: 13pt)
]

#slide(section: "01. is good enough good enough?")[
  #v(0.05cm)
  #block(fill: panel, inset: (x: 14pt, y: 11pt), radius: 2pt, width: 100%)[
    #text(size: 13pt, fill: accent)["schnell und absolut good enough für alles, was ich damit treibe."]
    #v(0.2em)
    #text(size: 10pt, fill: muted)[ralf stockmann on deepseek v4.1 flash in opencode, freakshow fs315, nov 2026]
  ]
  #v(0.35cm)
  #block(fill: panel, inset: (x: 14pt, y: 11pt), radius: 2pt, width: 100%)[
    #set text(size: 11.5pt)
    #text(size: 9pt, fill: muted)[android bench 2.0 · long agentic coding tasks · 5 runs each]
    #v(0.3em)
    #grid(
      columns: (1fr, 6em, 7.5em, 6em),
      row-gutter: 0.6em,
      text(fill: muted)[model], text(fill: muted)[pass], text(fill: muted)[completion], text(fill: muted)[cost],
      [claude sonnet 5.5], [40 %], [81 %], [\$1,575],
      [claude opus 5.5], [37 %], [86 %], [\$1,150],
      text(fill: accent)[deepseek v4.1 flash], text(fill: accent)[17 %], text(fill: accent)[71 %], text(fill: accent)[\$10],
    )
  ]
  #v(0.35cm)
  #note[a hundred times cheaper, under half the pass rate. for the plotting script: fine.\
  for the analysis with your name on it: think about it.]
  #v(0.1cm)
  #note(size: 9.5pt)[pass: share of tasks fully solved, every check green. completion: how much of each task got done, 0--1.\
  deepseek row as read on air. the leaderboard moves: developer.android.com/bench]
]

#slide(section: "01. where to compare")[
  #v(0.3cm)
  #table-panel(
    keyw: 13.5em, size: 12.5pt,
    text(fill: accent)[artificial analysis], [leaderboards, open vs closed over time, cost per task],
    text(fill: accent)[openrouter], [one account, hundreds of models. ask five heads the same question],
    text(fill: accent)[llmfit], [#raw("uvx llmfit") #h(0.3em) which models actually fit on this machine],
  )
  #v(0.45cm)
  #b([same model name, different model],
    sub: [in atlas, our e-conversion assistant, the cheapest openrouter provider (fp4) silently dropped tool-call arguments. we now route by quantization], size: 13pt)
  #opt[
    #b([could e-conversion host a head for all of us?],
      sub: [one model on our own hardware, behind whatever body you like. something to discuss, not a promise], size: 13pt)
  ]
  #v(0.2cm)
  #note[benchmarks tell half the story. the other half is your own task: try it on that.]
]

#slide(section: "01. curated beats more")[
  #v(0.5cm)
  #align(center)[
    #text(size: 18pt, fill: accent)["more data beats clever algorithms,\ but better data beats more data."]
    #v(0.2cm)
    #note[— peter norvig, director of research and search quality at google]
  ]
  #v(0.6cm)
  #b([the same holds for context], sub: [200 pages of pdf in the chat: it reads all of it and weighs none of it], size: 14pt)
  #b([one page of what matters beats the whole folder], sub: [what is ground truth, what it must not touch, how we do things here], size: 14pt)
  #v(0.3cm)
  #rule()
  #v(0.3cm)
  #note[how to give it better context in practice: CLAUDE.md, skills, connectors, handovers.\ that is most of the rest of this workshop.]
]

#slide(section: "01. what it is")[
  #v(0.25cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.0cm,
    {
      b([reads and writes your files], sub: [runs your shell, searches the web], size: 13pt)
      b([enormous working memory], sub: [no memory of yesterday], size: 13pt)
      b([shallow expertise in nearly everything], sub: [electrochemistry and your python env alike], size: 13pt)
      b([never gets bored], sub: [the 200th spectrum gets the care of the first], size: 13pt)
    },
    {
      b([credulous], sub: [believes you, the paper, its first hypothesis], size: 13pt)
      b([sycophantic], sub: [agrees with you. and with the opposite], size: 13pt)
      b([biased to action], sub: [would rather do the wrong thing than ask], size: 13pt)
      b([uncalibrated], sub: [sounds the same whether right or wrong], size: 13pt)
    },
  )
  #v(0.3cm)
  #align(center)[#text(size: 15pt, fill: accent)[an eager collaborator with no instinct for self-doubt]]
]

#opt[
  #task(
    "01. a game — 5 minutes",
    [> ask it about the thing you know best.\
     #h(1.05em) count the questions until it says something wrong.],
    b([pick your niche], sub: [your material, your technique, your instrument], size: 14pt),
    b([push], sub: [ask for numbers, references, the why behind the why], size: 14pt),
    b([stop at the first wrong statement], sub: [note the count, and how confident it sounded], size: 14pt),
    ends: [tally on the flipchart. the interesting number is not the average.],
  )
]


// ══ 02. extending your agent ══════════════════════════════════════════

#slide(section: "02. four ways to extend it")[
  #v(0.3cm)
  #table-panel(
    keyw: 8.5em, size: 13pt,
    text(fill: accent)[CLAUDE.md], [what it knows when it starts. always loaded],
    text(fill: accent)[skill], [a recipe with a name and a trigger. loaded when relevant],
    text(fill: accent)[mcp server], [a new sense: tools it did not have],
    text(fill: accent)[artifact], [a page instead of a file. for people, not for the agent],
  )
  #v(0.6cm)
  #note(size: 13pt)[rule of thumb: if you explain the same thing twice, write it down instead.]
]

#slide(section: "02. three levels of CLAUDE.md")[
  #v(0.25cm)
  #stack(
    spacing: 0.5cm,
    block(fill: panel, inset: 11pt, radius: 2pt, width: 100%)[
      #text(size: 13pt, fill: accent)[\~/.claude/CLAUDE.md #h(1em) #text(size: 10pt, fill: muted)[global]]
      #v(0.2em)
      #text(size: 11.5pt)[how it talks to me. always loaded.]
    ],
    block(fill: panel, inset: 11pt, radius: 2pt, width: 92%)[
      #text(size: 13pt, fill: accent)[proposals/CLAUDE.md #h(1em) #text(size: 10pt, fill: muted)[domain]]
      #v(0.2em)
      #text(size: 11.5pt)[how it writes in my field. one per kind of work.]
    ],
    block(fill: panel, inset: 11pt, radius: 2pt, width: 84%)[
      #text(size: 13pt, fill: accent)[msca-2026/CLAUDE.md #h(1em) #text(size: 10pt, fill: muted)[task]]
      #v(0.2em)
      #text(size: 11.5pt)[what is ground truth here, and what it must not touch.]
    ],
  )
  #v(0.4cm)
  #note[they stack. the narrow file wins.]
]

#slide(section: "02. level 2 — a domain: proposals")[
  #v(0.15cm)
  #excerpt(
    [proposals/CLAUDE.md #h(0.5em) #text(fill: dim)[(excerpt, dec 2026)]], size: 11pt,
    [#cmd[] "add X" means the document should contain X in the right place. not a new paragraph.],
    [#cmd[] space is zero-sum. if an addition pushes a section over, name what to cut.],
    [#cmd[] if my comment conflicts with something established earlier, say so and ask.],
    [#cmd[] never use negation-then-correction: "it is not X, it is Y". state the claim.],
    [#cmd[] no em-dashes. active voice, always. open with the claim.],
    [#cmd[] never invent results, numbers, partners, citations, dates. leave \\todo{} instead.],
    [#cmd[] never edit any .bib file. i manage citations. flag what is missing.],
  )
  #v(0.4cm)
  #note[every review comment i got tired of receiving. the writing-voice section was distilled\ by the agent from my own proposals, then corrected by me.]
]

#slide(section: "02. a CLAUDE.md for a lab project")[
  #v(0.15cm)
  #excerpt(
    [templates/CLAUDE.experimental.md],
    [#cmd[] raw instrument files are read-only. never edit, rename or "clean" them in place.],
    [#cmd[] every number in a figure or table traces back to a raw file. say which.],
    [#cmd[] units in every column name and every axis label.],
    [#cmd[] never smooth, baseline-correct or drop points without saying so in the output.],
    [#cmd[] unsure what a column means? ask. do not guess from the header.],
    [#cmd[] distinguish measured / computed / assumed, inline.],
  )
  #v(0.4cm)
  #note[the useful half of this file is the prohibitions. name what it must not touch.]
]

#slide(section: "02. skills and servers i use")[
  #v(0.15cm)
  #table-panel(
    keyw: 7.6em, size: 11.5pt,
    text(fill: accent)[/journal], [end of session: a dated lab-notebook entry the next session reads first],
    text(fill: accent)[/wiki], [reads our group pages on collab. writes only after i approve the diff],
    text(fill: accent)[/hpc], [slurm: submit, status, sync, fetch #text(size: 9.5pt, fill: muted)[— github.com/PicoCentauri/hpc-tools]],
    text(fill: accent)[zotero], [my library as context. it cites what i have actually read],
    text(fill: accent)[eLabFTW], [the lab notebook, through e-conversion's mcp proxy. #text(fill: accent)[next slide]],
  )
  #v(0.4cm)
  #b([a #text(fill: accent)[skill] is a CLAUDE.md with a name and a trigger],
    sub: [plain markdown, optionally with scripts. you can write one in ten minutes], size: 13pt)
  #b([an #text(fill: accent)[mcp server] gives it a new sense],
    sub: [your library, your database, one day your instrument], size: 13pt)
]

#slide(section: "02. the lab notebook as a connector")[
  #v(0.2cm)
  #b([e-conversion runs an mcp server for eLabFTW],
    sub: [behind a registration page: paste your eLabFTW url and api key once, get a personal mcp url, valid 30 days], size: 13.5pt)
  #b([three profiles: read-only, hybrid, full],
    sub: [read-only browses and searches. hybrid adds publishing and metadata. start read-only], size: 13.5pt)
  #b([add the url as a connector in claude, or use it inside atlas],
    sub: [atlas also knows e-conversion's papers and people. same setup for datatagger], size: 13.5pt)
  #v(0.3cm)
  #prompt([> find last month's impedance runs on sample b7, plot them in our style,\
   #h(1.05em) attach the figure to the experiment, and tell me what you changed.], size: 12.5pt)
  #v(0.25cm)
  #note[the plot part you will build in block 04.]
]

#opt[
  #slide(section: "02. artifacts")[
    #v(0.4cm)
    #align(center)[#big[a page instead of a file]]
    #v(0.7cm)
    #b([an interactive plot your colleague can hover], sub: [instead of a png in slack], size: 14pt)
    #b([a small tool], sub: [a sample tracker, a unit converter, who has the glovebox when], size: 14pt)
    #b([private until you share it], sub: [then one link, inside the team], size: 14pt)
    #v(0.3cm)
    #note[the agent writes it. people use it.]
  ]
]


// ══ 03. agents at the instrument ══════════════════════════════════════

#if cfg.cases.sim_loop { include "cases/sim_loop.typ" }

#slide(section: "03. a ladder for the lab")[
  #v(0.35cm)
  #b([#text(fill: accent)[1] #h(0.3em) it reads],
    sub: [instrument exports, logs, the eLabFTW entry. any agent, today], size: 15pt)
  #b([#text(fill: accent)[2] #h(0.3em) it writes, you run],
    sub: [the measurement script, the sequence file, the sweep. you press start], size: 15pt)
  #b([#text(fill: accent)[3] #h(0.3em) it runs],
    sub: [closed loop: measure, look, choose the next point. needs an instrument that takes commands], size: 15pt)
  #v(0.5cm)
  #rule()
  #v(0.35cm)
  #note[most of you can do step 1 tomorrow. step 2 needs a programmable interface.\
  step 3 needs a lot of trust, and someone in the room.]
]

#slide(section: "03. the model hardware standard")[
  #v(0.2cm)
  #b([anthropic, research preview, 27 aug 2026],
    sub: [started with hhmi janelia. "a shared specification for AI agents to safely operate physical devices"], size: 13.5pt)
  #b([a device describes itself, a common driver talks to it],
    sub: [read/write primitives: get temperature, set temperature. via mcp, a cli, or an api], size: 13.5pt)
  #b([one janelia rig: seven vendor programs, now one interface],
    sub: [cmu ran dose-response experiments about three times faster], size: 13.5pt)
  #b([waitlist only. open source is planned],
    sub: [safety limits live in the device file. expert oversight is still the rule], size: 13.5pt)
  #v(0.3cm)
  #note[a direction, not something you install on monday. it is mcp, for hardware.]
]

#task(
  "03. your instruments — a discussion, 7 minutes",
  [> which of your instruments takes commands from a computer?],
  b([where could an agent run the next variation for you?], sub: [a temperature series, a potential sweep, an overnight repeat], size: 14pt),
  b([where should it only watch?], sub: [monitoring, logging into eLabFTW, flagging drift], size: 14pt),
  b([where must it never touch?], size: 14pt),
  ends: [open discussion. i take notes, we come back to them in block 06.],
)


// ══ 04. your turn: a plotting skill ═══════════════════════════════════

#slide(section: "04. a conversation you know")[
  #set text(size: 14pt)
  #v(0.2cm)
  #dialogue(
    ("student", [here is the figure!]),
    ("prof",    [nice. i can't read the labels, and red-green is not colourblind-safe.]),
    ("student", [fixed!]),
    ("prof",    [units? and the legend sits right on the peak.]),
    ("student", [fixed!!]),
    ("prof",    [... why is this one in a different font from figure 2?]),
  )
  #v(0.45cm)
  #note[every group has this conversation. every year. with every student.]
]

#slide(section: "04. i have the same conversation with my agent")[
  #v(0.15cm)
  #excerpt(
    [my prompts, october to december 2026], size: 11.5pt,
    [#cmd[] in panel b the inset text for ΔE is too long for the panel; the box overlaps the frame.],
    [#cmd[] please use align_labels in multi-panel figures.],
    [#cmd[] in fig 1 the ylabel is too large for the figure. its text is higher than the panel.],
    [#cmd[] why is the column blocked if there is a figure? not a good reading style.],
  )
  #v(0.45cm)
  #b([every one of these is now a line in my CLAUDE.md], sub: [legends inside the panel in an empty region, labels once per shared axis, the reference in black, our model in one strong hue], size: 13pt)
  #note[it never gets offended. it also never remembers, unless you write it down.]
]

#slide(section: "04. a skill is that conversation, written down once")[
  #v(0.2cm)
  #grid(
    columns: (1fr, 1.1fr),
    gutter: 0.8cm,
    block(fill: panel, inset: (x: 14pt, y: 12pt), radius: 2pt, width: 100%)[
      #set text(size: 11.5pt)
      #text(fill: accent)[sci-plot/] \
      ├── SKILL.md #h(0.4em) #text(fill: muted)[when, and the rules] \
      ├── house.mplstyle #h(0.4em) #text(fill: muted)[fonts, sizes] \
      └── plot\_helpers.py #h(0.4em) #text(fill: muted)[load, label]
    ],
    excerpt(
      [sci-plot/SKILL.md], size: 11pt,
      raw("---"),
      [name: sci-plot],
      [description: use whenever making a figure from experimental data ...],
      raw("---"),
      [#cmd[] axis labels as "quantity / unit"],
      [#cmd[] okabe-ito colours, never red next to green],
    ),
  )
  #v(0.5cm)
  #b([the description is the trigger], sub: [it decides when the skill loads. write it like a search query], size: 13pt)
  #b([the body is your prof], sub: [every correction you made today becomes one line], size: 13pt)
  #v(0.1cm)
  #note(size: 11pt)[more skills to read and steal: skills/ in this repo · github.com/anthropics/skills ·\ the skills list in your claude settings]
]

#task(
  "04. your turn — 25 minutes",
  [> make one good figure from a raw file.\
   #h(1.05em) then teach your agent to make it again.],
  b([pick a file], sub: [exercises/01-plot-skill/data: a cyclic voltammogram, an xrd pattern, an impedance spectrum. or your own], size: 13pt),
  b([argue until the figure is right], sub: [your group's style: fonts, sizes, colours, units. every correction is a line in the skill], size: 13pt),
  b([turn the conversation into a skill], sub: [claude code: \~/.claude/skills/ · claude.ai: zip the folder, upload it in settings], size: 13pt),
  b([test it on a second file, in a fresh session], sub: [if you have to correct it again, the skill is not done], size: 13pt),
  ends: [pairs, at least one working agent per pair. two of you show figure and skill at the end.],
)

#opt[
  #task(
    "04. stretch — if you are fast",
    [> turn your figure into an artifact: hover for values, zoom,\
     #h(1.05em) a slider for the scan rate.],
    b([share the link with your partner], size: 14pt),
    b([then ask: would i send this to my prof?], sub: [if not, what is missing goes into the skill], size: 14pt),
  )
]


// ══ 05. memory and handover ═══════════════════════════════════════════

#slide(section: "05. memory and handover")[
  #v(1.1cm)
  #align(center)[
    #big[context is king]
    #v(0.5cm)
    #text(size: 14pt, fill: muted)[the model is the same for all of us.\ what differs is what it knows when it starts.]
  ]
  #v(1.0cm)
  #note[and it starts from zero every single session.]
]

#slide(section: "05. before, during, after")[
  #v(0.2cm)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 0.7cm,
    {
      text(size: 16pt, fill: accent)[before]
      v(0.5em)
      b([the plan], sub: [it writes it, you read it. bad ideas are cheapest here], size: 12pt)
      b([the decisions], sub: [a short record: what, why, what we rejected], size: 12pt)
      b([the spec], sub: [agree what to build before it runs for 30 minutes #text(fill: dim)[(openspec)]], size: 12pt)
    },
    {
      text(size: 16pt, fill: accent)[during]
      v(0.5em)
      b([CLAUDE.md], sub: [what is true here, what not to touch], size: 12pt)
      b([skills], sub: [how we do things], size: 12pt)
    },
    {
      text(size: 16pt, fill: accent)[after]
      v(0.5em)
      b([the journal], sub: [what happened today, for me and my next session], size: 12pt)
      b([the handover], sub: [what happened, for someone else], size: 12pt)
    },
  )
  #v(0.3cm)
  #rule()
  #v(0.3cm)
  #note[the same habit three times: write it down. it reads faster than you can explain.]
]

#slide(section: "05. your own agent: the journal")[
  #v(0.15cm)
  #excerpt(
    [journal/2026-11-28.md], size: 11pt,
    [\# 2026-11-28 — b7-impedance],
    [\- 10:42 — fitted the equivalent circuit to the 25 °C series],
    [\- 16:05 — found the drift: the reference electrode, not the sample],
    [\#\#\# 16:05 — found the drift ...],
    text(fill: muted)[two paragraphs: what was done, what was decided, what is still open],
  )
  #v(0.4cm)
  #b([#text(fill: accent)[/journal] at the end of every session], sub: [a dated file per project. the next session reads it first], size: 13pt)
  #b([it is for you and your agent, not for the team], sub: [raw journals are too noisy to share. more on that in 06], size: 13pt)
  #note(size: 9.5pt)[illustrative entry. the skill is in the repo under skills/journal.]
]

#slide(section: "05. handing over to a colleague")[
  #v(0.15cm)
  #excerpt(
    [HANDOVER.md], size: 11.5pt,
    text(fill: accent)[\#\# tl;dr #h(0.5em) #text(fill: muted)[for humans. five lines. thirty seconds.]],
    [what this is · where it stands · the one thing you must know · who to ask],
    v(0.2em),
    text(fill: accent)[\#\# for the agent #h(0.5em) #text(fill: muted)[as long as it needs to be]],
    [goal · current state · decisions and why · what failed],
    [file map · how to verify the main result · open questions],
  )
  #v(0.45cm)
  #b([the tl;dr is for your colleague], sub: [if they stop reading there, they still know where it stands], size: 13pt)
  #b([the rest is for their agent], sub: [it has the patience you do not. dead ends included], size: 13pt)
]

#story(
  "05. a handover that paid off",
  [> the virial is off by a factor of 2 somewhere. if there is also a transpose error,\
   #h(1.05em) only a triclinic box will show it.  #text(fill: muted)[— my handover, 18 sep]],
  [next session: built exactly that test. 879 atoms, every classical term zeroed],
  [the factor of 2: settled to 0.0008 % against the model's analytic stress],
  [the transpose: real. tilted boxes lost their off-diagonal shift #text(fill: muted)[— forces off by up to 0.3 eV/Å]],
  [orthogonal boxes never see it. #text(fill: muted)[that is why it survived this long]],
)

#slide(section: "05. the prompt that writes one")[
  #v(0.15cm)
  #excerpt(
    [exercises/02-handover/prompt.md], size: 11.5pt,
    [#cmd[] write HANDOVER.md for a colleague who has never seen this project.],
    [#cmd[] start with a tl;dr of at most five lines that a human reads in 30 seconds.],
    [#cmd[] then a section for their agent: goal, state, decisions with reasons,],
    [#h(1.05em) dead ends, file map, how to verify the main result, open questions.],
    [#cmd[] only claims you can point to a file or a log for. mark the rest "unverified".],
  )
  #v(0.45cm)
  #note[share it however you share things: slack, the repo, a team project. it is just a file.\
  the skill version is in the repo under skills/handover.]
]

#task(
  "05. your turn — 10 minutes",
  [> let your agent write a handover for something you are working on right now.],
  b([swap with your neighbour], size: 14pt),
  b([they read only the tl;dr], sub: [do they know what it is and where it stands?], size: 14pt),
  b([they give the whole file to their agent and ask it three questions], sub: [does it answer, or does it guess?], size: 14pt),
  ends: [what was missing is your next CLAUDE.md line.],
)


// ══ 06. the team knowledge base ═══════════════════════════════════════

#slide(section: "06. the question you asked me")[
  #v(0.9cm)
  #align(center)[
    #big[how do we share what our agents know?]
  ]
  #v(0.8cm)
  #b([my own agents], sub: [roughly solved: CLAUDE.md, skills, the journal], size: 14pt)
  #b([one colleague], sub: [a handover file], size: 14pt)
  #b([a whole group], sub: [open. i do not have the answer. here is what i have seen, and what i do], size: 14pt)
]

#slide(section: "06. where team knowledge could live")[
  #v(0.1cm)
  #table-panel(
    keyw: 13em, size: 11.5pt,
    text(fill: accent)[a repo of markdown], [versioned, greppable, agents love it. humans need git],
    text(fill: accent)[an obsidian vault], [markdown with links and a nice ui. syncing is your problem],
    text(fill: accent)[collab / confluence], [where humans already look. #text(fill: accent)[what i do:] /wiki, after approval],
    text(fill: accent)[eLabFTW], [right next to the data, structured. and now an mcp connector away],
    text(fill: accent)[team projects], [shared files and instructions in claude. only inside claude],
    text(fill: accent)[an agent-kept wiki], [the agent writes it from its own work. two slides on],
  )
  #v(0.4cm)
  #note[they are not exclusive. the real question is which one is the source of truth.]
]

#slide(section: "06. the tension")[
  #v(0.25cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.0cm,
    {
      text(size: 16pt, fill: accent)[a page for humans]
      v(0.5em)
      b([short and curated], size: 12.5pt)
      b([readable on a phone], size: 12.5pt)
      b([skips the obvious], size: 12.5pt)
    },
    {
      text(size: 16pt, fill: accent)[a page for agents]
      v(0.5em)
      b([long and exhaustive], size: 12.5pt)
      b([every path, flag and edge case], size: 12.5pt)
      b([nothing is obvious], size: 12.5pt)
    },
  )
  #v(0.3cm)
  #rule()
  #v(0.3cm)
  #b([two layers per page], sub: [a human summary on top, the agent appendix below or linked], size: 13pt)
  #b([one index.md], sub: [one line per page, so an agent can decide what to open], size: 13pt)
  #b([keep raw agent journals out], sub: [a shared space full of session logs is a shared space nobody reads], size: 13pt)
]

#slide(section: "06. what an agent-written wiki looks like")[
  #v(0.15cm)
  #block(fill: panel, inset: (x: 14pt, y: 12pt), radius: 2pt, width: 100%)[
    #set text(size: 11.5pt)
    #grid(
      columns: (11em, 1fr),
      row-gutter: 0.55em,
      text(fill: accent)[raw/], text(fill: muted)[execution traces. never edited],
      text(fill: accent)[wiki/index.md], [one line per page: problem · root cause · fix],
      text(fill: accent)[wiki/patterns/], [one short page per failure or strategy],
      text(fill: accent)[skills/], [the recipes, each linked to the patterns behind it],
    )
  ]
  #v(0.4cm)
  #b([wikiskill, google, arxiv 2608.27454, aug 2026],
    sub: [an agent compiles its own runs into this. the skills get rolled back when they fail, the wiki never], size: 13pt)
  #b([it is one agent learning from itself, not a team wiki],
    sub: [but the shape is worth stealing: short pages, a one-line index], size: 13pt)
]

#task(
  "06. your knowledge base — 15 minutes",
  [> what does this group know that is written down nowhere?],
  b([what got lost the last time someone left?], size: 14pt),
  b([where does it live today?], sub: [heads, slack, eLabFTW, a usb stick, a folder on someone's desktop], size: 14pt),
  b([who curates it?], sub: [if the answer is nobody, the answer is the agent, and someone reviews], size: 14pt),
  ends: [pick one experiment to run for a month: one place, one format, one person who checks.],
)


// ══ 07. where it goes wrong ═══════════════════════════════════════════

#if cfg.cases.proposal { include "cases/proposal.typ" }
#if cfg.cases.near_misses { include "cases/near_misses.typ" }

#slide(section: "07. where it goes wrong, in a lab")[
  #v(0.2cm)
  #b([it will happily fit noise],
    sub: [nothing in the loop tells it the data was garbage. look at the raw data first], size: 14pt)
  #b([a cleaned figure is a changed figure],
    sub: [smoothing, baselines, dropped points. undeclared, that is enhancement], size: 14pt)
  #b([inherited text reads as verified text],
    sub: [it carried "10 ns per concentration" from my old draft into a manuscript. the real number was 1.5--2.7 ns], size: 14pt)
  #b([your unpublished data is in someone else's cloud],
    sub: [know what your agreements allow. a local head is an option], size: 14pt)
  #v(0.35cm)
  #align(center)[#text(size: 15pt, fill: accent)[you are the only calibration in the loop]]
]

#task(
  "07. one rule each — 5 minutes",
  [> back to the flipchart from the start. what moved?],
  b([one rule you will follow from tomorrow], sub: [a sticky note. it is your first CLAUDE.md line], size: 14pt),
  b([what did we not answer?], sub: [that is the next workshop], size: 14pt),
  ends: [slides, exercises and skills: #cfg.repo],
)

#slide(section: "further reading")[
  #v(0.05cm)
  #let r(who, what, where) = {
    grid(columns: (1fr,), row-gutter: 0.15em,
      text(size: 11.5pt)[#who #h(0.3em) #text(fill: accent)[#what]],
      text(size: 9.5pt, fill: muted)[#where])
    v(0.3em)
  }
  #r([b. rolauffs et al.], [rethinking the scientific method in the age of AI],
     [nature reviews bioengineering, january 2026 #h(0.5em)·#h(0.5em) the basis of the risk slides])
  #r([l. tang et al. (google)], [wikiskill: agent experience compiled into persistent knowledge],
     [arXiv:2608.27454, august 2026])
  #r([anthropic], [previewing the model hardware standard], [anthropic.com/news/model-hardware-standard-research-preview, 27 august 2026])
  #r([m. zechner], [what i learned building an opinionated and minimal coding agent], [mariozechner.at, november 2025 #h(0.5em)·#h(0.5em) the pi harness])
  #r([fission-ai], [openspec: spec-driven development for coding agents], [github.com/Fission-AI/OpenSpec])
  #r([google android], [android bench 2.0 · artificial analysis], [developer.android.com/bench #h(0.5em)·#h(0.5em) artificialanalysis.ai])
  #r([t. pritlove, r. stockmann et al.], [freakshow fs315 "handtaschenwaldi"], [freakshow.fm, 25 november 2026, chapter "ai coding performance" (german)])
  #v(0.1cm)
  #note(size: 11pt)[all links, and everything else the slides mention: resources.md in the repo]
]

#slide(section: "colophon")[
  #v(0.2cm)
  #text(size: 17pt, fill: accent)[i did not write this talk either]
  #v(0.5cm)
  #b([what i gave it], sub: [a braindump, last workshop's repo, a colleague's deck, a podcast transcript, one keynote slide], size: 13pt)
  #b([what it gave back], sub: [the agenda, every slide, the exercises, the skills, the repo, this sentence], size: 13pt)
  #b([what i did], sub: [picked the topics, argued with the drafts, pressed compile], size: 13pt)
  #v(0.5cm)
  #rule()
  #v(0.4cm)
  #note[the point is not that it is good. the point is that you can check it:\ the typst source and the whole history are in the repo.]
]

#page(footer: none)[
  #v(2.4cm)
  #align(center)[
    #text(size: 24pt, fill: accent)[thanks.]
    #v(0.7cm)
    #text(size: 13.5pt)[questions later? a workflow that works for you? tell me.]
    #v(0.25cm)
    #note[i always want to hear what people tried, what worked, and what did not.]
    #v(0.6cm)
    #text(size: 11.5pt, fill: muted)[#cfg.mail #h(0.6em)\/\/#h(0.6em) matrix: #cfg.matrix #h(0.6em)\/\/#h(0.6em) #cfg.repo]
    #v(0.8cm)
    #text(size: 12pt, fill: muted, raw(cfg.shell + " _"))
  ]
]
