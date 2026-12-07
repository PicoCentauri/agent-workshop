// agents at the bench — 2 h workshop for an experimental group
// compile:  typst compile slides.typ
// fonts:    JetBrains Mono  (https://www.jetbrains.com/lp/mono/)
// audience, date and the 90-minute cut live in config.typ.

#import "config.typ": cfg
#import "theme.typ": *

// minutes on the task slides: (2 h, 90 min)
#let mins(long, short) = if cfg.short { str(short) } else { str(long) }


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

#slide[
  #head[outline]
  #v(0.15cm)
  #set text(size: 14pt)
  #grid(
    columns: (2.4em, 1fr),
    row-gutter: 0.78em,
    text(fill: accent)[01.], [agents: chat or agent, head and body, the context window, tokens],
    text(fill: accent)[02.], [extending it: CLAUDE.md, skills, connectors],
    text(fill: accent)[03.], [creating a plotting skill],
    text(fill: accent)[04.], [where does what live: wiki, git, skills],
    text(fill: accent)[05.], [memory and handover],
    text(fill: accent)[06.], [agents at the instrument],
    text(fill: accent)[07.], [where it goes wrong],
  )
  #v(0.45cm)
  #rule()
  #v(0.3cm)
  #note[this is how i work, and how people i know work. not best practice: there is none yet.\
  the field moves monthly, and so do my opinions. interrupt me.]
  #v(0.15cm)
  #note(size: 10pt)[“refs” next to the page number: sources, numbered in resources.md in the repo.]
]

#slide(section: "the one idea of today")[
  #v(0.9cm)
  #align(center)[
    #big[context is king]
    #v(0.5cm)
    #text(size: 14pt, fill: muted)[the model is the same for all of us.\ what differs is what it knows when it starts.]
  ]
  #v(0.8cm)
  #b([true for your agent], sub: [blocks 01--03: what it can touch, CLAUDE.md, skills, connectors], size: 13pt)
  #b([true for the next student], sub: [block 04: where the group's knowledge lives], size: 13pt)
  #b([true for you, in six months], sub: [block 05: the journal and the handover], size: 13pt)
]

#task(
  "00. who is in the room — " + mins(8, 6) + " minutes",
  [> one line per question. we collect them, on the board or out loud.],
  b([what are you clauding?], sub: [the thing you actually used it for this week], size: 14pt),
  b([where are you uncomfortable?], sub: [what you would not let it touch, or would not tell it], size: 14pt),
  b([what do you want to learn today?], size: 14pt),
  b([what did you discover recently?], sub: [a trick, a failure, a surprise], size: 14pt),
)

// ══ 01. agents ══════════════════════════════════════════════════════

#divider("01", [agents], sub: [chat or agent, head and body, open models, the context window, tokens], ends: [#if cfg.short [a tour of the app] else [a tour of the app, and a game if there is time]], blocks: ("01", "02", "03", "04", "05", "06", "07"))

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
  #prompt([live, twice, on the same folder of raw files: the chat at the end of this block, claude code before your hands-on.], size: 12pt)
  #v(0.2cm)
  #note[my default loop: the chat writes the markdown brief, the agent executes it. more on my setup in a minute.]
]

#slide(section: "01. head and body", refs: (4,))[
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
      b([predicts the next token], sub: [a token: a word, or a piece of one], size: 12pt)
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

#slide(section: "01. what is already on your plan", refs: (1, 2))[
  #v(0.05cm)
  #table-panel(
    keyw: 8.4em, size: 11.5pt,
    text(fill: accent)[chat], [questions, papers, turning a vague idea into a brief],
    text(fill: accent)[projects], [a chat with standing files and instructions. shareable in the team],
    text(fill: accent)[artifacts], [a page instead of an answer: a plot you can hover, a tracker],
    text(fill: accent)[connectors], [access to other systems, via mcp: your literature, your lab notebook],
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
  #b([one unit of work per session, then /journal], sub: [a skill that logs the session. the next one reads it first], size: 13pt)
]

#slide(section: "01. swap the head, swap the body", refs: (5, 6, 7, 8, 9))[
  #v(0.2cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.0cm,
    {
      text(size: 15pt, fill: accent)[open-weight heads]
      v(0.5em)
      b([deepseek v4.x · glm-5.3 · qwen 4 · kimi], sub: [mostly from china, mostly very good. qwen4-35b-a3b: open since dec 2026, fits one good gpu], size: 12.5pt)
      b([ollama · lm studio · vllm], sub: [on a laptop, a workstation, a university gpu], size: 12.5pt)
    },
    {
      text(size: 15pt, fill: accent)[open bodies]
      v(0.5em)
      b([opencode], sub: [any provider, any local model], size: 12.5pt)
      b([pi], sub: [minimal on purpose: four tools, a tiny system prompt], size: 12.5pt)
    },
  )
  #v(0.2cm)
  #rule()
  #v(0.3cm)
  #b([your data never leaves the building], sub: [unpublished results, industry partners, anything under an nda], size: 13pt)
  #b([the weights do not change under you], sub: [a pinned model is a reproducible method. a cloud model is updated whenever], size: 13pt)
  #b([cheap helpers], sub: [a small local head as a subagent: sorting, summarising, first passes. the big head checks], size: 13pt)
]

#slide(section: "01. is good enough good enough?", refs: (11, 12))[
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
      text(fill: accent)[deepseek v4.1 flash], text(fill: accent)[17 %], text(fill: accent)[71 %], text(fill: accent)[\$9.90],
    )
  ]
  #v(0.35cm)
  #note[a hundred times cheaper, under half the pass rate. for the plotting script: fine.\
  for the analysis with your name on it: think about it.]
  #v(0.1cm)
  #note(size: 9.5pt)[pass: share of tasks fully solved, every check green. completion: how much of each task got done, 0--1.\
  deepseek row as read on air. the leaderboard moves: developer.android.com/bench]
]

#slide(section: "01. ask a second head", refs: (13, 14))[
  #v(0.1cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 0.9cm,
    align: horizon,
    {
      image("img/jdd.jpg", width: 100%)
      v(0.1cm)
      text(size: 7pt, fill: dim)[\@LukeberryPi on x, aug 2026]
    },
    {
      b([a joke, and a real technique], sub: [a second model reviews the first one's work. it has other blind spots], size: 13pt)
      b([openrouter makes it cheap], sub: [one account, the same question to five heads], size: 13pt)
      b([same for people], sub: [a second pair of eyes on the analysis is the oldest trick we have], size: 13pt)
    },
  )
]

#opt[
#slide(section: "01. where to compare", refs: (10, 14, 15, 34))[
  #v(0.3cm)
  #table-panel(
    keyw: 13.5em, size: 12.5pt,
    text(fill: accent)[artificial analysis], [leaderboards, open vs closed over time, cost per task],
    text(fill: accent)[openrouter], [one account, hundreds of models. ask five heads the same question],
    text(fill: accent)[llmfit], [#raw("uvx llmfit") #h(0.3em) what fits here. rough scores, a dated default list],
  )
  #v(0.45cm)
  #b([same model name, different model],
    sub: [in atlas, our e-conversion assistant, the cheapest openrouter provider ran a compressed (fp4) copy that silently dropped tool-call arguments. we now check what a provider runs], size: 13pt)
  #b([could e-conversion host a head for all of us?],
    sub: [one model on our own hardware, behind whatever body you like. something to discuss, not a promise], size: 13pt)
  #v(0.2cm)
  #b([your own benchmark],
    sub: [five questions from your work with answers you know. every new head gets them. leaderboards are the other half], size: 13pt)
]
]

#slide(section: "01. how much fits in its head", refs: (16, 17, 18))[
  #v(0.1cm)
  #table-panel(
    keyw: 17.5em, size: 12pt,
    text(fill: muted)[head], text(fill: muted)[context window, in tokens],
    [claude opus/sonnet/haiku 5.5], [1M #text(fill: muted)[— in the app and in claude code]],
    [claude code, by default], [compacts near 400k #text(fill: muted)[— summarises, keeps going]],
    [deepseek v4.1 flash, glm-5.3], [1M, on paper],
    [the same, on your own gpu], [what the memory allows #text(fill: muted)[— ollama often starts at 4k to 32k]],
  )
  #v(0.45cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 0.8cm,
    b([1 token ≈ 3/4 of a word], sub: [a paper ≈ 10k. a thesis ≈ 100k. 1M ≈ ten theses], size: 13pt),
    b([numbers are expensive], sub: [the cv file from the exercise, 175 kb: some 50--70k tokens, for one curve], size: 13pt),
  )
  #v(0.15cm)
  #note[choosing a head: the size is rarely the limit any more. how well it uses a long window is.\
  and on your own hardware, the memory.]
]

#slide(section: "01. a full head is not a clear head", refs: (19, 20))[
  #v(0.5cm)
  #align(center)[
    #big[it gets worse long before it is full]
  ]
  #v(0.6cm)
  #b([the same question, two prompts], sub: [the 300 tokens that matter, or the whole 113k-token history: all 18 models tested did better on the short one], size: 13.5pt)
  #b([the almost-right paragraph hurts most], sub: [distractors cost more the longer the input. the old version of the script, last month's calibration], size: 13.5pt)
  #b([compaction is a summary you did not write], sub: [it forgets what it judged unimportant. every body does it differently: a summary, a handover, a memory store (mem0, honcho). you decide better what matters], size: 13.5pt)
  #v(0.2cm)
  #note(size: 9.5pt)[measured on older models. same direction since.]
]

#slide(section: "01. curated beats more", refs: (21,))[
  #v(0.5cm)
  #align(center)[
    #text(size: 18pt, fill: accent)["more data beats clever algorithms,\ but better data beats more data."]
    #v(0.2cm)
    #note[— peter norvig, director of research and search quality at google]
  ]
  #v(0.6cm)
  #b([the same holds for context], sub: [200 pages of pdf in the chat: it reads all of it and weighs none of it], size: 14pt)
  #b([one page of what matters beats the whole folder], sub: [what is ground truth, what it must not touch, how we do things here], size: 14pt)
]

#slide(section: "01. what fills it, and what to do", refs: (22,))[
  #v(0.1cm)
  #block(fill: panel, inset: (x: 13pt, y: 11pt), radius: 2pt, width: 100%)[
    #set text(size: 11pt)
    #grid(
      columns: (9.5em, 1fr, 1.25fr),
      row-gutter: 0.75em,
      column-gutter: 0.8em,
      text(fill: muted)[you], text(fill: muted)[what fills the window], text(fill: muted)[do this],
      text(fill: accent)[read papers], [every page of every pdf], [give it the section, not the folder],
      text(fill: accent)[analyse data], [the raw numbers, if you paste them], [let it run code on the file. it reads ten lines, not ten thousand],
      text(fill: accent)[code with tests], [test output, logs, every file it opens], [one task per session, a fresh one for the next. let a second agent (a subagent) run the tests and report back],
      text(fill: accent)[work all day], [everything so far, then a lossy summary], [before it compacts: the journal or a handover (block 05). start fresh from that],
      text(fill: accent)[the group wiki], [whatever it finds, old pages included], [short pages, a one-line index. block 04],
    )
  ]
  #v(0.35cm)
  #b([always on: CLAUDE.md, skill descriptions, connector tools], sub: [paid on every turn. CLAUDE.md holds its standing instructions (block 02): keep it short, put the long how-to in a skill], size: 13pt)
  #v(0.05cm)
  #note[the rest of this workshop is how to fill the window well: CLAUDE.md, skills, connectors, handovers.]
]

#slide(section: "01. the currency is tokens", refs: (3,))[
  #v(0.1cm)
  #b([you are not billed per question, you are billed per token],
    sub: [and every turn re-sends the conversation: a long session costs more per message than a short one], size: 13pt)
  #b([two limits, not one, and they are yours],
    sub: [a five-hour session limit, and a weekly cap on top. per person, not shared with the group], size: 13pt)
  #b([the five hours start with your first message, not at midnight],
    sub: [so i say #text(fill: accent)["good morning claude"] when i sit down. the clock starts on my terms, not mid-afternoon], size: 13pt)
  #v(0.2cm)
  #block(fill: panel, inset: (x: 13pt, y: 10pt), radius: 2pt, width: 100%)[
    #set text(size: 11pt)
    #grid(columns: (1fr, 10.5em), row-gutter: 0.5em,
      [a question with no files attached], text(fill: muted)[rounding error],
      [a plot from one data file, with a skill], text(fill: muted)[a few percent],
      [a focused code change, with tests], text(fill: muted)[a few percent],
      [a day of analysis and a write-up], text(fill: muted)[most of a session],
      [an overnight autonomous loop], text(fill: muted)[several sessions],
    )
  ]
  #v(0.15cm)
  #text(size: 10.5pt, fill: muted)[orders of magnitude, from my own use. in claude code, /usage shows yours: the real numbers move.]
]

#demo[the claude app, on my laptop]

#opt[
  #task(
    "01. a game — 5 minutes",
    [> ask it about the thing you know best.\
     #h(1.05em) count the questions until it says something wrong.],
    b([pick your niche], sub: [your material, your technique, your instrument], size: 14pt),
    b([push], sub: [ask for numbers, references, the why behind the why], size: 14pt),
    b([stop at the first wrong statement], sub: [note the count, and how confident it sounded], size: 14pt),
    ends: [we collect the counts. the interesting number is not the average.],
  )
]

// ══ 02. extending your agent ═════════════════════════════════════════

#divider("02", [extending it], sub: [CLAUDE.md, skills, connectors, the lab notebook], ends: [your lab notebook as a connector], blocks: ("01", "02", "03", "04", "05", "06", "07"))


#slide(section: "02. four ways to extend it")[
  #v(0.3cm)
  #table-panel(
    keyw: 8.5em, size: 13pt,
    text(fill: accent)[CLAUDE.md], [what it knows when it starts. always loaded],
    text(fill: accent)[skill], [a recipe with a name and a trigger. loaded when relevant],
    text(fill: accent)[connector], [mcp server: a new sense, tools it did not have],
    text(fill: accent)[artifact], [a page instead of a file. for people, not for the agent],
  )
  #v(0.6cm)
  #note(size: 13pt)[rule of thumb: if you explain the same thing twice, write it down instead.]
]

#slide(section: "02. three levels of CLAUDE.md", refs: (23, 27))[
  #v(0.25cm)
  #stack(
    spacing: 0.5cm,
    block(fill: panel, inset: 11pt, radius: 2pt, width: 100%)[
      #text(size: 13pt, fill: accent)[\~/.claude/CLAUDE.md #h(1em) #text(size: 10pt, fill: muted)[global]]
      #v(0.2em)
      #text(size: 11.5pt)[how it talks to me: tables with numbers, short briefs. always loaded.]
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
  #note[they stack. the narrow file wins. "write clean code" changes nothing: it knows.\ write where things are, and what is different here.]
]

#slide(section: "02. level 2 — a domain: proposals", refs: (23,))[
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

#slide(section: "02. a CLAUDE.md for a lab project", refs: (23, 27))[
  #v(0.15cm)
  #excerpt(
    [templates/CLAUDE.experimental.md #h(0.5em) #text(fill: dim)[(excerpt)]],
    [#cmd[] raw instrument files are read-only. never edit, rename or "clean" them in place.],
    [#cmd[] every number in a figure or table traces back to a raw file. say which.],
    [#cmd[] units in every column name and every axis label.],
    [#cmd[] never smooth, baseline-correct or drop points without saying so in the output.],
    [#cmd[] unsure what a column means? ask. do not guess from the header.],
    [#cmd[] distinguish measured / computed / assumed, inline.],
  )
  #v(0.4cm)
  #note[the useful half of this file is the prohibitions. name what it must not touch.\ what must never happen: a permission rule too. a line is followed mostly, a rule always.]
]

#opt[
#slide(section: "02. what the studies say about these files", refs: (24, 25, 26, 27))[
  #v(0.2cm)
  #b([short, specific, and written by you],
    sub: [it knows the basics. say where things are and what is different here. written by people: +4 % solved tasks. by the agent itself: slightly worse. both: +20 % cost], size: 13pt)
  #b([it saves time when people maintain it],
    sub: [on real repositories: median runtime −29 %, output tokens −17 %], size: 13pt)
  #b([most files say how to build, few say what not to break],
    sub: [security or performance: in one file of seven. in a lab: name what it must not touch], size: 13pt)
  #b([one fact, one place],
    sub: [the CLAUDE.md says one thing, the wiki another, the code a third: it picks one and does not tell you], size: 13pt)
  #v(0.2cm)
  #note(size: 9.5pt)[the studies: coding agents on code repositories. the lab is my extrapolation.]
]
]

#slide(section: "02. skills and servers i use", refs: (29, 30, 31, 32))[
  #v(0.15cm)
  #table-panel(
    keyw: 7.6em, size: 11.5pt,
    text(fill: accent)[/journal], [end of session: a dated journal entry the next session reads first],
    text(fill: accent)[/wiki], [reads our group pages on collab. writes only after i approve the diff],
    text(fill: accent)[/hpc], [slurm: submit, status, sync, fetch #text(size: 9.5pt, fill: muted)[— github.com/picocentauri/hpc-tools]],
    text(fill: accent)[zotero], [my library as context. it cites what i have actually read],
    text(fill: accent)[elabftw], [the lab notebook, through e-conversion's mcp proxy. #text(fill: accent)[next slide]],
  )
  #v(0.4cm)
  #b([a #text(fill: accent)[skill] is a CLAUDE.md with a name and a trigger],
    sub: [plain markdown, optionally with scripts. you can write one in ten minutes], size: 13pt)
  #b([an #text(fill: accent)[mcp server] gives it a new sense],
    sub: [your library, your database, one day your instrument], size: 13pt)
]

#slide(section: "02. the lab notebook as a connector", refs: (32, 33, 34))[
  #v(0.2cm)
  #b([e-conversion runs an mcp server for elabftw],
    sub: [behind a registration page: paste your elabftw url and api key once, get a personal mcp url, valid 30 days], size: 13.5pt)
  #b([three profiles: read-only, hybrid, full],
    sub: [read-only browses and searches. hybrid adds publishing and metadata. start read-only], size: 13.5pt)
  #b([add the url as a connector in claude, or use it inside atlas],
    sub: [atlas, e-conversion's assistant, also knows our papers and people. same setup for datatagger], size: 13.5pt)
  #v(0.3cm)
  #prompt([> find last month's impedance runs on sample b7, plot them in our style,\
   #h(1.05em) attach the figure to the experiment, and tell me what you changed.], size: 12.5pt)
  #v(0.25cm)
  #note[the plot part you will build in block 03.]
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

// ══ 03. creating a plotting skill ═══════════════════════════════════

#divider("03", [creating a plotting skill], sub: [the conversation you keep having with your prof, written down once], ends: [a look at claude code, then hands-on in pairs, #mins(18, 15) minutes], blocks: ("01", "02", "03", "04", "05", "06", "07"))


#slide(section: "03. a conversation you know")[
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

#slide(section: "03. i have the same conversation with my agent", refs: (29,))[
  #v(0.15cm)
  #excerpt(
    [my prompts, october to december 2026], size: 11.5pt,
    [#cmd[] in panel b the inset text for ΔE is too long for the panel; the box overlaps the frame.],
    [#cmd[] please use align_labels in multi-panel figures.],
    [#cmd[] in fig 1 the ylabel is too large for the figure. its text is higher than the panel.],
    [#cmd[] why is the column blocked if there is a figure? not a good reading style.],
  )
  #v(0.45cm)
  #b([every one of these now lives in my plotting skill, not in my global CLAUDE.md], sub: [legends inside the panel in an empty region, labels once per shared axis, the reference in black, our model in one strong hue], size: 13pt)
  #note[it never gets offended. it also never remembers, unless you write it down.]
]

#slide(section: "03. a skill is that conversation, written down once", refs: (29, 35, 36))[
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
      [sci-plot/SKILL.md #h(0.5em) #text(fill: dim)[(excerpt)]], size: 11pt,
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
  #note(size: 11pt)[where should your skill live when it works? block 04. more skills to read and steal: skills/ in this repo · github.com/anthropics/skills ·\ the skills list in your claude settings]
]

#task(
  "03. on my laptop: claude code — " + mins(3, 2) + " minutes",
  [> the same folder, now in claude code:\
   #h(1.05em) what is in here? plot the cv.],
  b([it walks over to the data], sub: [reads the files, says what it found, asks before it runs anything], size: 13.5pt),
  b([/context], sub: [what fills the window before you have typed a word: system prompt, tools, your CLAUDE.md], size: 13.5pt),
  b([where things live], sub: [CLAUDE.md in the project folder, your skills in ~/.claude/skills/, the limits in /usage], size: 13.5pt),
  ends: [in the app instead? settings, skills, upload a zip. same skill, same rules.],
)

#task(
  "03. your turn — " + mins(18, 15) + " minutes",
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
    "03. stretch — if you are fast",
    [> turn your figure into an artifact: hover for values, zoom,\
     #h(1.05em) a slider for the scan rate.],
    b([share the link with your partner], size: 14pt),
    b([then ask: would i send this to my prof?], sub: [if not, what is missing goes into the skill], size: 14pt),
  )
]

#if cfg.pause != none {
  pause(cfg.pause)[still building your skill? keep going. everyone else: coffee.]
}

// ══ 04. where does what live ══════════════════════════════════════════

#divider("04", [where does what live], sub: [four kinds of documentation, wikis, git, a home for the group's skills], ends: [we map where your stuff lives, together], blocks: ("01", "02", "03", "04", "05", "06", "07"))


#slide(section: "04. the question you asked me")[
  #v(0.9cm)
  #align(center)[
    #big[how do we share what our agents know?]
  ]
  #v(0.8cm)
  #b([my own agents], sub: [roughly solved: CLAUDE.md, skills, the journal], size: 14pt)
  #b([one colleague], sub: [a handover file], size: 14pt)
  #b([a whole group], sub: [open. this block: what i have seen, and what i do], size: 14pt)
]

#slide(section: "04. context is king, for humans too")[
  #v(0.5cm)
  #prompt([> "i found a new way to measure heights in the stm!"], size: 15pt)
  #v(0.5cm)
  #b([the fifth student in a while to tell their pi this], sub: [the method is well established in the group. it is in no paper, so nobody finds it], size: 14pt)
  #b([the student was not wrong. they just started from zero], sub: [exactly like an agent without a CLAUDE.md], size: 14pt)
  #v(0.4cm)
  #note[i have to know where the knowledge is, and how to save it. for code, analysis and measurements.]
]

#slide(section: "04. there is not one thing called documentation", refs: (37,))[
  #note[often in science: one giant notebook full of equations is the whole documentation. there are four kinds.]
  #v(0.25cm)
  #let cell(title, purpose, analogy, lab) = block(
    fill: panel, inset: (x: 12pt, y: 10pt), radius: 2pt, width: 100%, height: 3.35cm,
  )[
    #text(size: 14pt, fill: accent)[#title] #h(0.4em) #text(size: 10pt, fill: muted)[#purpose]
    #v(0.15em)
    #text(size: 10.5pt, fill: muted)[#analogy]
    #v(0.2em)
    #text(size: 11.5pt)[#lab]
  ]
  #grid(
    columns: (1fr, 1fr),
    gutter: 0.35cm,
    cell([tutorials], [learning], ["teaching a child to cook"], [your first cv measurement. your first job on the cluster]),
    cell([how-to guides], [a task], ["a recipe"], [calibrate the reference electrode. fit an impedance spectrum]),
    cell([explanation], [understanding], ["an essay on the history of cooking"], [why we polish the electrode this way. why this model]),
    cell([reference], [information], ["an encyclopaedia entry on an ingredient"], [the paper, the manual, the sample record, the api docs]),
  )
  #v(0.15cm)
  #note(size: 9.5pt)[after the divio documentation system by daniele procida, now diátaxis (diataxis.fr)]
]

#slide(section: "04. where each kind lives", refs: (37, 38))[
  #v(0.05cm)
  #block(fill: panel, inset: (x: 13pt, y: 11pt), radius: 2pt, width: 100%)[
    #set text(size: 11.5pt)
    #grid(
      columns: (8.5em, 1fr, 1fr),
      row-gutter: 0.65em, column-gutter: 0.8em,
      text(fill: muted)[kind], text(fill: muted)[for people], text(fill: muted)[for the agent],
      text(fill: accent)[tutorial], [the wiki: onboarding pages], text(fill: muted)[agents need no onboarding. students do],
      text(fill: accent)[how-to], [the wiki, the readme next to the code], [skills: a how-to written for the agent],
      text(fill: accent)[reference], [papers in zotero, manuals, elabftw records], [connectors, the facts in CLAUDE.md],
      text(fill: accent)[explanation], [the wiki, the thesis, decision records], [the handover, the "why" in CLAUDE.md],
    )
  ]
  #v(0.35cm)
  #b([not documentation: the journal], sub: [a raw log, for you and your agent. keep it out of the shared wiki], size: 13pt)
  #b([not next to the code: raw data], sub: [elabftw or institutional storage; nomad or zenodo when you publish], size: 13pt)
  #note[page length follows the kind, not the reader. a tutorial stays short; a reference can be as long as it needs.]
]

#slide(section: "04. not everything is a skill")[
  #v(0.3cm)
  #b([people should learn it #text(fill: muted)[→] a tutorial on the wiki], sub: [the stm heights. a skill would teach the agent and leave the sixth student in the dark], size: 14pt)
  #b([the agent should repeat it #text(fill: muted)[→] a skill], sub: [your plotting style. the export you clean the same way every week], size: 14pt)
  #b([it is a fact #text(fill: muted)[→] reference], sub: [elabftw, the paper, a line in CLAUDE.md], size: 14pt)
  #b([it is a decision #text(fill: muted)[→] explanation], sub: [a decision record, the handover], size: 14pt)
  #v(0.3cm)
  #note[often it is both: the tutorial for people, and a skill that links to it.]
]

#slide(section: "04. wikis rot")[
  #v(0.2cm)
  #b([the old problem: nobody updates the wiki], sub: [the page is from 2019. the setup changed twice since], size: 14pt)
  #b([agents make updating cheap, not automatic], sub: [someone still has to say: read the page, compare it with what we did, propose a change], size: 14pt)
  #b([so make it part of finishing], sub: [/journal for me, /wiki for the group. i approve every change before it goes out], size: 14pt)
  #v(0.3cm)
  #prompt([> read our wiki page on regenerating the glovebox, compare it with what we did\
   #h(1.05em) today, and show me the changes you would make.], size: 12.5pt)
  #v(0.25cm)
  #note[the human effort shrinks to one prompt and one review. it does not go away.]
]

#opt[
#slide(section: "04. what an agent-written wiki looks like", refs: (39,))[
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
]

#slide(section: "04. git, the essence", refs: (40,))[
  #v(0.15cm)
  #b([repo, commit, diff], sub: [a folder with a history. a commit is a save point. a diff shows exactly what changed], size: 13.5pt)
  #b([git is the undo button for your agent], sub: [commit before you let it loose. git diff shows what it really did. one command takes it back], size: 13.5pt)
  #b([a branch is a safe place to try something], sub: [if it works, merge it. if not, throw it away. the main line never noticed], size: 13.5pt)
  #b([all of it lives on your laptop], sub: [git needs no server. the next slide is about where the history goes online], size: 13.5pt)
  #v(0.3cm)
  #note[no git course today: github.com/git-guides. and your agent knows git better than most of us.]
]

#slide(section: "04. github and gitlab: git, online", refs: (41, 42, 43))[
  #v(0.15cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 0.8cm,
    block(fill: panel, inset: (x: 14pt, y: 12pt), radius: 2pt, width: 100%, height: 3.2cm)[
      #set align(horizon)
      #grid(columns: (1.4cm, 1fr), column-gutter: 0.4cm, align: horizon,
        image("img/gitlab.svg", width: 1.2cm),
        [#text(size: 15pt, fill: accent)[gitlab.lrz.de] \ #text(size: 10.5pt, fill: muted)[where i keep confidential work. tum login]])
    ],
    block(fill: panel, inset: (x: 14pt, y: 12pt), radius: 2pt, width: 100%, height: 3.2cm)[
      #set align(horizon)
      #grid(columns: (1.4cm, 1fr), column-gutter: 0.4cm, align: horizon,
        image("img/github.svg", width: 1.2cm),
        [#text(size: 15pt, fill: accent)[github.com] \ #text(size: 10.5pt, fill: muted)[code that should be seen outside the lab, and get contributors from other labs. proespm lives here]])
    ],
  )
  #v(0.45cm)
  #b([two backends for the same git], sub: [they store the history online and add what a team needs around it. i choose by who should see it: confidential goes to the lrz, visible goes to github], size: 13.5pt)
  #b([issues, pull requests, review], sub: [the discussion lives next to the code. a good first pr: a typo in the docs, fixed in the web editor], size: 13.5pt)
  #b([ask well, people and agents alike], sub: [what you expected, what happened instead, a minimal example. be kind to whoever helps], size: 13.5pt)
  #v(0.2cm)
  #note[you need a github account anyway: the issues of nearly every package you use live there.]
]

#slide(section: "04. code has a life cycle", refs: (43,))[
  #v(0.1cm)
  #align(center)[
    #text(size: 15pt)[personal repo #text(fill: accent)[→] group repo #text(fill: accent)[→] public]
    #h(1.2em) #text(size: 12pt, fill: muted)[(or deleted, which is fine)]
  ]
  #v(0.35cm)
  #b([move it up when], sub: [a second person uses it · you copy it into a second project · it made a figure in a paper], size: 13pt)
  #b([let most one-off analysis die], sub: [but let it die in git, not on a desktop], size: 13pt)
  #b([your dashboard: proespm-py3], sub: [the group depends on it, it lives under one person's github account. lines are blurry, and that is normal], size: 13pt)
  #b([agents make code cheap to write, so it sprawls], sub: [they also make promoting it cheap: "turn this notebook into a package with tests"], size: 13pt)
  #v(0.15cm)
  #note(size: 11.5pt)["we have important code pieces of how to do something that are not even inside a repository." — me, 2022]
]

#slide(section: "04. a home for the group's skills", refs: (30, 44))[
  #v(0.25cm)
  #b([one repo with the skills your group's agents use], sub: [a claude code plugin on github or gitlab. install once: #raw("/plugin install group-skills --marketplace <owner>/<repo>")], size: 13.5pt)
  #b([a tool and its skill belong together], sub: [my hpc-tools: the script and the skill that drives it, in one repo, versioned together], size: 13.5pt)
  #b([review a skill like code], sub: [it runs with your permissions, on your data], size: 13.5pt)
  #v(0.3cm)
  #note[a starter is in the workshop repo: templates/group-skills. copy it, rename it, push it.]
]

#task(
  "04. where does your stuff live — " + mins(8, 6) + " minutes",
  [> name the things you own:\
   #h(1.05em) a script, a protocol, a calibration file, a trick.],
  b([put it where it lives now], sub: [the wiki, a repo, elabftw, zotero. or "my head", "my desktop", "a usb stick"], size: 14pt),
  b([then move it to where it should live], sub: [tutorial, how-to, reference, explanation. personal, group, public], size: 14pt),
  b([pick one to fix this month], size: 14pt),
  ends: [we collect it on the board or in a shared note. one agent pass turns that into a draft "where things live" page for your wiki.],
)

// ══ 05. memory and handover ═══════════════════════════════════════════

#divider("05", [memory and handover], sub: [before, during, after: the journal and the handover], ends: [swap handovers with your neighbour], blocks: ("01", "02", "03", "04", "05", "06", "07"))


#slide(section: "05. context is king, for you")[
  #v(1.1cm)
  #align(center)[
    #big[and for you, in six months]
    #v(0.5cm)
    #text(size: 14pt, fill: muted)[after the holidays you start from zero too.\ like the agent, every session. like the next student.]
  ]
  #v(1.0cm)
  #note[so the same habit, one more time: write it down where the next reader looks.]
]

#slide(section: "05. before, during, after", refs: (47,))[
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
  #note[the same habit three times: write it down. it reads faster than you can explain,\ and it outlives the context window.]
]

#slide(section: "05. your own agent: the journal", refs: (29,))[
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
  #b([it is for you and your agent, not for the team], sub: [raw journals are too noisy to share. see block 04], size: 13pt)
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
    [goal · current state · decisions and why · dead ends],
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

#slide(section: "05. the prompt that writes one", refs: (29,))[
  #v(0.15cm)
  #excerpt(
    [exercises/03-handover/prompt.md #h(0.5em) #text(fill: dim)[(excerpt)]], size: 11.5pt,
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
  "05. on my laptop: a handover — 2 minutes",
  [> write HANDOVER.md for a colleague who has never seen this project.],
  b([on a real project of mine], sub: [it reads the journal, the git log and the code. minutes for it, none for me], size: 13.5pt),
  b([then a fresh session gets only the file], sub: [and i ask it something it could not know otherwise], size: 13.5pt),
  ends: [your turn: the same prompt, on your project.],
)

#task(
  "05. your turn — " + mins(7, 6) + " minutes",
  [> let your agent write a handover for something you are working on right now.],
  b([swap with your neighbour], size: 14pt),
  b([they read only the tl;dr], sub: [do they know what it is and where it stands?], size: 14pt),
  b([they give the whole file to their agent and ask it three questions], sub: [does it answer, or does it guess?], size: 14pt),
  ends: [what was missing is your next CLAUDE.md line.],
)

// ══ 06. agents at the instrument ══════════════════════════════════════

#divider("06", [agents at the instrument], sub: [from the compute cluster to the lab bench], ends: [a short discussion], blocks: ("01", "02", "03", "04", "05", "06", "07"))


#if cfg.cases.sim_loop { include "cases/sim_loop.typ" }

#slide(section: "06. a ladder for the lab", refs: (32, 48))[
  #v(0.25cm)
  #b([#text(fill: accent)[1] #h(0.3em) it reads],
    sub: [instrument exports, logs, the elabftw entry. any agent, today], size: 14pt)
  #b([#text(fill: accent)[2] #h(0.3em) it writes, you run],
    sub: [the measurement script, the sequence file, the sweep. you press start], size: 14pt)
  #b([#text(fill: accent)[3] #h(0.3em) it runs],
    sub: [closed loop: measure, look, choose the next point. needs an instrument that takes commands], size: 14pt)
  #if cfg.short [
    #b([where it is going: the model hardware standard],
      sub: [anthropic, research preview, aug 2026, with hhmi janelia. mcp for devices: "get temperature", "set temperature". waitlist only], size: 14pt)
  ]
]

#opt[
#slide(section: "06. the model hardware standard", refs: (48,))[
  #v(0.2cm)
  #b([anthropic, research preview, 27 aug 2026],
    sub: [started with hhmi janelia. "a shared specification for ai agents to safely operate physical devices"], size: 13.5pt)
  #b([a device describes itself, a common driver talks to it],
    sub: [read/write primitives: get temperature, set temperature. via mcp, a cli, or an api], size: 13.5pt)
  #b([one janelia rig: seven vendor programs, now one interface],
    sub: [cmu ran dose-response experiments about three times faster], size: 13.5pt)
  #b([waitlist only. open source is planned],
    sub: [safety limits live in the device file. expert oversight is still the rule], size: 13.5pt)
  #v(0.3cm)
  #note[a direction, not something you install on monday. it is mcp, for hardware.]
]
]

#task(
  "06. your instruments — 3 minutes",
  [> which of your instruments takes commands from a computer?],
  b([where could an agent run the next variation for you?], sub: [a temperature series, a potential sweep, an overnight repeat], size: 14pt),
  b([where should it only watch?], sub: [monitoring, logging into elabftw, flagging drift], size: 14pt),
  b([where must it never touch?], size: 14pt),
  ends: [open discussion. i take notes, they go on the wiki page from block 04.],
)

// ══ 07. close ═════════════════════════════════════════════════════════

#divider("07", [where it goes wrong], sub: [my proposal, the risks in a lab, one rule each], ends: [one rule each], blocks: ("01", "02", "03", "04", "05", "06", "07"))


#if cfg.cases.proposal { include "cases/proposal.typ" }

#if cfg.cases.near_misses { include "cases/near_misses.typ" }

#slide(section: "07. where it goes wrong, in a lab", refs: (49,))[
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
  "07. one rule each — " + mins(4, 3) + " minutes",
  [> back to what we collected at the start. what moved?],
  b([one rule you will follow from tomorrow], sub: [say it out loud. it is your first CLAUDE.md line], size: 14pt),
  b([what did we not answer?], sub: [that is the next workshop], size: 14pt),
  ends: [slides, exercises and skills: #cfg.repo],
)

#slide(section: "further reading")[
  #v(0.05cm)
  #let r(n, who, what, where) = {
    grid(columns: (3.2em, 1fr),
      text(size: 9.5pt, fill: dim)[#n],
      grid(columns: (1fr,), row-gutter: 0.45em,
        text(size: 11.5pt)[#who #h(0.3em) #text(fill: accent)[#what]],
        text(size: 9.5pt, fill: muted)[#where]))
    v(0.1em)
  }
  #r([49], [b. rolauffs et al.], [rethinking the scientific method in the age of ai],
     [nature reviews bioengineering, january 2026 #h(0.5em)·#h(0.5em) the basis of the risk slides])
  #r([39], [l. tang et al. (google)], [wikiskill: agent experience compiled into persistent knowledge],
     [arxiv 2608.27454, august 2026])
  #r([48], [anthropic], [previewing the model hardware standard], [anthropic.com/news/model-hardware-standard-research-preview, 27 august 2026])
  #r([6], [m. zechner], [what i learned building an opinionated and minimal coding agent], [mariozechner.at, november 2025 #h(0.5em)·#h(0.5em) the pi harness])
  #r([47], [fission-ai], [openspec: spec-driven development for coding agents], [github.com/fission-ai/openspec])
  #r([19], [k. hong, a. troynikov, j. huber (chroma)], [context rot], [trychroma.com/research/context-rot, july 2025])
  #r([12, 15], [google android], [android bench 2.0 · artificial analysis], [developer.android.com/bench #h(0.5em)·#h(0.5em) artificialanalysis.ai])
  #r([11], [t. pritlove, r. stockmann et al.], [freakshow fs315 "handtaschenwaldi"], [freakshow.fm, 25 november 2026, chapter "ai coding performance" (german)])
  #v(0.1cm)
  #note(size: 11pt)[all links, and everything else the slides mention: resources.md in the repo, by number]
]

#slide(section: "colophon")[
  #v(0.2cm)
  #text(size: 17pt, fill: accent)[i did not write this talk either]
  #v(0.5cm)
  #b([what i gave it], sub: [a braindump, last workshop's repo, a colleague's deck, a podcast transcript, one keynote slide, three months of my journals and prompts, my CLAUDE.md files and skills, reviews from our team lead and an open-models colleague], size: 13pt)
  #b([what it gave back], sub: [the agenda, every slide, the exercises, the new skills, the repo, this sentence], size: 13pt)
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
