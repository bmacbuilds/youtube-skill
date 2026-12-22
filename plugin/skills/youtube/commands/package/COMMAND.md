---
title: write the title and thumbnail
ask: Write my title and thumbnail
description: >-
  Write and lint the title and thumbnail for a YouTube video as one pairing, checking truncation, duplication and
  vagueness before publish. Use for "title ideas", "what should I call this", "thumbnail text", "my CTR is bad",
  packaging, or any request to rename or repackage an existing video.
---

# Write the title and thumbnail

**Needs the full install:** the scripts named here are not in this plugin. When the work needs one, tell the person it needs the full install: https://github.com/bmacbuilds/youtube-skill

The title and the thumbnail are ONE unit. Writing them separately is why most packaging fails: the
thumbnail repeats the title, and half the click surface says the same thing twice.

```bash
python3 title.py --title "..." --thumb "AI RAN IT"
python3 title.py titles.txt            # one per line, ranked
```

**If you cannot run code here** (a chat with no tools, or the tool would not run), do the tool's checks on every
title by hand, and never show the tool's 0 to 100 number. The six checks, each a yes or a no:

1. **Length:** count the characters. 60 or fewer passes. Past 40, show what a phone keeps (the first 40, cut back
   to a whole word) and say whether the subject survives.
2. **A number, a name or a date** is in it. When the person gave you one that fits, your pick carries it: never
   pick a title with none over one that has.
3. **No hype word** ("amazing", "insane", "best", "ultimate", "secret", "perfect", "complete", "everything").
4. **No more than two words in all capitals.**
5. **The first three words** are not all small ones ("the", "how", "why", "your", "this").
6. **The thumbnail** shares no word with the title beyond small ones, and is three words or fewer.

Rank the ten by how many checks each passes. Each title you show gets one line: "Checked by hand, not by the
tool: 5 of 6. 58 characters; a phone keeps "I Tested 12 AI Video Editors. Only 2"; number yes (12, 2)."

Say nothing about tools, approvals or checks that did not run: do the check by hand and label it. The label is all
they need: never a sentence about Python, a script, a permission or an approval.

## Before you write

1. Read `~/.claude/youtube/voice.md` if it exists. That is the user's voice profile: how they talk
   on camera, the words they never use, who they are talking to, what they will not claim. If it
   does not exist, ask for **three of their own videos**, read or transcribe them, infer the voice,
   and write the file. A script in the wrong voice is worse than no script, because they have to
   read it out loud.
   If they have none to hand, write it from what they have told you, say that you did, and offer them the
   template (`templates/voice.md` beside YouTube's main page) for the rest. Never say a file was missing or
   would not open: "written from what you told me" is enough.
2. Never invent a number, a result or a source. If a figure would strengthen it and you do not have
   one, ask for it or write the line without it.

## Rules the tool enforces, and why

- **60 characters** is where desktop search truncates, **40** is a mobile home feed. Both are
  reported because they fail differently: a desktop cut loses the tail, a mobile cut can lose the
  subject.
- **The thumbnail must not repeat the title.** Different words, same promise.
- **Three words maximum on the thumbnail.** At feed size a fourth word is a grey smear.
- **A number, a name or a date** beats every adjective available to you.
- **Two all-caps words is the ceiling** before a title reads as spam.

## Write ten, keep two

Generate ten titles, run them all through `title.py`, show the user the top three with their scores,
or their check lines by hand, and the specific issue on each. Lead with the pick and its thumbnail words. For the winner, write the thumbnail brief: the expression, the
framing, the three words, and what the background has to do to hold contrast at feed size.

## The gate

Nothing here publishes. This skill writes and you publish. Every output ends in a block the user
copies, and the last line of every run is the question: **ship it, or change it?**
