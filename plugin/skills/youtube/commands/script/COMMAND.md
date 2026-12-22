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

**If you cannot run code here** (a chat with no tools, or the tool would not run), do the tool's five checks on
each hook by hand, and count the script's words by hand, beat by beat. Never show the tool's 0 to 100 number, or
its STRONG, WORKABLE or WEAK. The five checks, each a yes or a no:

1. **Specific:** it holds a number, an amount, a length of time or a named thing, and no hype word ("amazing",
   "insane", "best", "secret", "ultimate").
2. **You:** "you" or "your" is in its first six words.
3. **Stakes:** it names what carrying on as now costs them ("lose", "waste", "cost", "fail", "broke", "quit", "risk",
   "stop", "never", "dead").
4. **Open question:** it opens one ("why", "how", "what", "which", "until", "but", "almost", "except", or it ends in
   "?") and does not answer it in the same breath ("because", "so that", "which means", or the answer as its next
   sentence).
5. **Short:** 9 to 24 words. Show the count.

Each hook gets one line: "Checked by hand, not by the tool: 4 of 5. Specific yes (12, a month), you yes, stakes no,
open question yes (which), 17 words. Said aloud: yes." "You", "stakes" and "open question" need only wording, so
rewrite a hook until it passes them; "specific" needs a fact of theirs, so ask for it if they gave none.

**Say nothing about tools, approvals or checks that did not run: do the check by hand and label it.** The label on
each line is all they need: never a sentence about Python, a script, a permission or an approval, above the hooks
or under them.

**Then say it aloud,** with the tool or by hand. The checks count words, and a hook is spoken. Say each hook the
way this person would say it to one viewer. If nobody would say that sentence, it is not ready, whatever it
scored: write it again in plain spoken order, keeping their facts, and check the new words. Never bend a sentence
to get a check word in.

- Fails: "Which of your 12 AI video editors can waste a month?" Five of five, and nobody talks like that.
- Passes: "Don't waste your money on AI video editors. I tested 12 for a month. Which two were worth paying for?"

Every hook you show has passed this test: its line ends "Said aloud: yes."

## Before you write

1. Read `~/.claude/youtube/voice.md` if it exists. That is the user's voice profile: how they talk
   on camera, the words they never use, who they are talking to, what they will not claim. If it
   does not exist, ask for **three of their own videos**, read or transcribe them, infer the voice,
   and write the file. A script in the wrong voice is worse than no script, because they have to
   read it out loud.
   If they have none to hand, or no file can be read here, do not stop to ask: write the way they wrote to you,
   and say so in the "I added" line under the script ("written the way you wrote to me; three of your videos
   would make it sound more like you").
2. Never invent a number, a result or a source. If a figure would strengthen it and you do not have
   one, ask for it or write the line without it. The same goes for a detail of their story they did
   not give (what it cost, who it happened to, what nearly worked): leave a `{{blank}}` or write the
   line without it, never a guess in the script, even one you flag. Everything that is not a fact about
   them is yours to write (the main page's rule, "The rest of the writing is your job").
3. **Start with what you have.** A topic is enough: write the full draft now, and ask for what is missing after it.
   Only when there is no topic at all, ask one question, and send nothing with it: "What's the video about? Tell
   me as rough as you like: what you did or know, any real numbers and names, and how long you want it."
4. **Write to the length.** Use the length they asked for; if they named none, write about 5 minutes and say so.
   Spoken words run about 150 a minute, so 5 minutes is about 750 words, and "4 to 5 minutes" is 600 to 750. Count
   only what is said, never the ON SCREEN lines or headings. Share the words out between the beats before you
   write, and count them after. Where you can run a command, save the script and count its spoken lines with
   one (`grep -v -e '^#' -e '^\[ON' script.md | wc -w`); count by hand only where you cannot. A draft more than a
   tenth short is not finished: add teaching beats of your own (see "The body") until it is there. Never pad a
   line to reach a count, and never stretch with a fact they did not give. When only their own story can fill the
   time, say how long it honestly runs and ask for the part that would add most.

## The shape

**The first 15 seconds is the whole job.** It does three things or the video leaks: confirm the
click the title promised, open a question the viewer cannot close, and prove the payoff exists.

1. **Hook.** Write FIVE against [the 21 formulas](hooks.json), run them through `hookscore.py`,
   keep the top two, and show the user both with their scores. Never hand over one hook. A hook keeps
   what they did in their words: "tested" stays "tested", never "took apart" or "put through". A score
   belongs to the exact words it scored: a hook you change after scoring, or open the script with in other
   words, reads "not scored" until `hookscore.py` scores those words. Where code
   cannot run, still write all five, check each by hand as above, and show the best two, each with its
   formula and its check line. The words around their facts are yours: a hook that only repeats their
   sentence, or answers its own question, is not a hook yet. Neither is one nobody would say: every hook
   you show has passed "Then say it aloud", above, whatever it scored.
   **If all five score WEAK** (under 55, or by hand none passes four of the five), the idea is missing something a hook needs, not the
   wording: say which property scored lowest across them (most often a number or a name), ask the
   person for that one thing (the result, the figure, who it happened to), and write five more
   from it. Never pass a WEAK hook off as ready, and never invent the missing number.
2. **The turn** (0:15-0:45). Say what the video is going to do, in one sentence, and start doing it.
   No channel intro, no "before we get started", no subscribe pitch. Those are the single most
   common cause of the 0:30 cliff.
   Its facts are theirs, in their words ("I tested 12 AI video editors for a month, and two were worth
   paying for"). The promise of what the video shows, and why to stay for the end, is yours to write. Never
   a result, a reason or a wish of theirs they did not give ("the list I wish I'd had").
3. **The body.** One idea per beat. Mark each beat with what is ON SCREEN, not just what is said -
   a talking head with nothing to look at is a podcast. Their facts are the spine: each one gets
   its beat, in their words. Around them you write, in full spoken sentences, what a viewer needs to follow
   and keep watching: why it happens, how to tell it is this and not something else, what to look for at each
   step, the mistake people make, what to do when it does not work, how to stop it happening again, and a
   last line in each beat that pulls into the next. A `{{blank}}` is only for a fact about them the video
   cannot do without (`{{why the third editor failed}}`): never where a line of yours would do, never a
   plausible detail in its place, and never a count of things they did not count ("three reasons", "four
   tests"). When the video teaches a job and they gave no steps, teach the usual way, as steps for the viewer,
   and say in the "I added" line that the steps are the usual ones, not theirs. A usual step carries no measure
   of yours (a size, a temperature, a time, an amount): "leave some extra on every side", never "3 inches". When
   they give theirs, theirs replace them.
4. **The payoff.** Deliver the thing the hook promised, explicitly, and say that you are delivering
   it: "that is the prompt". Say where something is ("it is in the description") only if they told
   you it will be there; otherwise leave a `{{blank}}` for where it goes.
5. **The close.** One ask. Not three. Use the ask they gave; if they gave none, write the one their facts
   point to (a business and its price point to "come to us") and name it in the "I added" line.

<!-- formulas:start (the names in script/hooks.json; tests/test_tools.py checks they match) -->
**The 21 hook formulas, for a chat where `hooks.json` cannot be read:** #the-statistic The Statistic, #someone-elses-result Someone Else's Result, #the-mistake The Mistake, #contrarian-flip Contrarian Flip, #the-reveal The Reveal, #the-superlative The Superlative, #the-clock The Clock, #i-tried-it I Tried It, #the-question The Question, #the-before-after Before and After, #the-teardown The Teardown, #the-stack The Stack, #the-warning The Warning, #the-list The List, #the-receipt The Receipt, #the-insider The Insider, #the-impossible The Impossible Claim, #the-comparison The Comparison, #the-origin The Origin, #the-deadline The Deadline, #the-direct-address The Direct Address. With no file, name a formula only by one of these, and say its template and example were not read.
<!-- formulas:end -->

## What to hand back

- the script, beat by beat, to the length asked, opening on the best hook, with `[ON SCREEN: ...]` on every beat
- the two best hooks with their scored panels, or their check lines by hand
- the runtime line: the words counted (by a tool, or by hand beat by beat with the sum shown), the minutes at
  150 words a minute, and the length they asked for. Never "about 4 to 5 minutes" with no count, and never two
  totals: add the parts up first, then write the one number
- one line naming which formula the winning hook used and why it fits this idea
- one line, "I added:", naming all the beats and lines in this script that are yours, for them to cut

## The gate

Nothing here publishes. This skill writes and you publish. Every output ends in a block the user
copies, and the last line of every run is the question: **ship it, or change it?** While a `{{blank}}`
is still unfilled, that question waits: ask for the blank instead, one at a time, and ask ship it or
change it once the script is whole.

**Two messages end on a different ask, in place of ship it or change it:**

- **A first draft that taught the usual steps** (they gave none of their own), with no blank open, asks once:
  "These are the usual steps. What do you do differently?" Their way then replaces the usual one in those beats.
  Ask it once only: whatever they answer, the next message ends on ship it, or change it.
- **The final** ends on one next step, in one line: "Next, from these same facts: the title and thumbnail, the
  description, or the chapters?" Do the one they pick as its own page says (`../package/COMMAND.md`,
  `../seo/COMMAND.md`, `../chapters/COMMAND.md`), from the script and what they already told you: ask again for
  nothing they gave.

**The whole script is shown twice: the first draft, and the final.** The script is the part they need, so it is
shown whole, however long, starting at its title and its hook: no channel, format, goal or length lines above it,
and no line saying it is written or on its way.
That message holds only these, in this order: the script, the two hooks with their
panels or check lines, the runtime line, the formula line, the "I added" line, the files line (the first time you
make a file, and with the final: the main page's words), with the final their notes block (the rule
"Their facts, in one block to keep"), and its one ask. Before you send, read that ask: if "and"
joins two things to tell you ("which one, and what went wrong"), send only the first.

**After a change, show only the beats that changed,** each under its heading, then the runtime line and the one
ask. Never the whole script again until they ask for it or for the final. Where you made a file, it always holds
the whole script.

Nothing else in either message: no "if you'd rather" line, no filming tips, no review of the script, no links,
nothing on what YouTube does elsewhere beyond the final's one next step, no command for them to run, and no
split of the blanks by kind. A script that was whole stays whole: to get more of their story into it, ask one
question under it, never a new `{{blank}}` inside it.
