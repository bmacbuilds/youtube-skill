---
title: write a video script
ask: Write a script for my next video
description: >-
  Write a YouTube video script from a raw idea - hook options off 21 formulas, scored, then the full spoken script
  with the retention beats marked. Use whenever the user wants a video script, a hook, an opening line, "what should I
  say", "write my next video", or is about to record and does not have the first fifteen seconds yet.
---

# Write a video script

**Needs the full install:** the scripts named here are not in this plugin. When the work needs one, tell the person it needs the full install: https://github.com/bmacbuilds/youtube-skill

One idea into a script somebody finishes.

One tool lives in this folder and it actually runs, with the formulas it reads. Use it. Do not eyeball the hook.

```bash
python3 hookscore.py hooks.txt              # rank your hook options
python3 hookscore.py --hook "one line"      # score a single one
```

**If you cannot run code here** (a chat with no tools), say so once, show the hooks unscored, and never show a score a tool did not produce.
Give no word count or runtime either: say the length is not measured, and that `hookscore.py` and a word count at 150 words
a minute measure it where code runs. Offer the person the commands above to run themselves.

## Before you write

1. Read `~/.claude/youtube/voice.md` if it exists. That is the user's voice profile: how they talk
   on camera, the words they never use, who they are talking to, what they will not claim. If it
   does not exist, ask for **three of their own videos**, read or transcribe them, infer the voice,
   and write the file. A script in the wrong voice is worse than no script, because they have to
   read it out loud.
   If they have none to hand, write it from what they have told you, say that you did, and offer them the
   template (`templates/voice.md` beside YouTube's main page) for the rest.
2. Never invent a number, a result or a source. If a figure would strengthen it and you do not have
   one, ask for it or write the line without it. The same goes for a detail of their story they did
   not give (what it cost, who it happened to, what nearly worked): leave a `{{blank}}` or write the
   line without it, never a guess in the script, even one you flag.

## The shape

**The first 15 seconds is the whole job.** It does three things or the video leaks: confirm the
click the title promised, open a question the viewer cannot close, and prove the payoff exists.

1. **Hook.** Write FIVE against [the 21 formulas](hooks.json), run them through `hookscore.py`,
   keep the top two, and show the user both with their scores. Never hand over one hook.
   **If all five score WEAK** (under 55), the idea is missing something a hook needs, not the
   wording: say which property scored lowest across them (most often a number or a name), ask the
   person for that one thing (the result, the figure, who it happened to), and write five more
   from it. Never pass a WEAK hook off as ready, and never invent the missing number.
2. **The turn** (0:15-0:45). Say what the video is going to do, in one sentence, and start doing it.
   No channel intro, no "before we get started", no subscribe pitch. Those are the single most
   common cause of the 0:30 cliff.
3. **The body.** One idea per beat. Mark each beat with what is ON SCREEN, not just what is said -
   a talking head with nothing to look at is a podcast. Build the body only from what they told you.
   A beat their story does not fill yet is its ON SCREEN line and one `{{blank}}` naming what goes
   there (`{{why the third editor failed}}`), never a plausible detail, and never a count of things
   they did not count ("three reasons", "four tests").
4. **The payoff.** Deliver the thing the hook promised, explicitly, and say that you are delivering
   it: "that is the prompt, it is in the description".
5. **The close.** One ask. Not three.

<!-- formulas:start (the names in script/hooks.json; tests/test_tools.py checks they match) -->
**The 21 hook formulas, for a chat where `hooks.json` cannot be read:** #the-statistic The Statistic, #someone-elses-result Someone Else's Result, #the-mistake The Mistake, #contrarian-flip Contrarian Flip, #the-reveal The Reveal, #the-superlative The Superlative, #the-clock The Clock, #i-tried-it I Tried It, #the-question The Question, #the-before-after Before and After, #the-teardown The Teardown, #the-stack The Stack, #the-warning The Warning, #the-list The List, #the-receipt The Receipt, #the-insider The Insider, #the-impossible The Impossible Claim, #the-comparison The Comparison, #the-origin The Origin, #the-deadline The Deadline, #the-direct-address The Direct Address. With no file, name a formula only by one of these, and say its template and example were not read.
<!-- formulas:end -->

## What to hand back

- the two best hooks with their scored panels
- the script, beat by beat, with `[ON SCREEN: ...]` on every beat
- the runtime estimate at 150 words per minute
- one line naming which formula the winning hook used and why it fits this idea

## The gate

Nothing here publishes. This skill writes and you publish. Every output ends in a block the user
copies, and the last line of every run is the question: **ship it, or change it?** While a `{{blank}}`
is still unfilled, that question waits: ask for the blank instead, one at a time, and ask ship it or
change it once the script is whole.
