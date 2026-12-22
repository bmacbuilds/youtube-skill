---
title: read my retention graph
ask: Tell me where viewers leave
description: >-
  Read a YouTube Studio audience-retention export and find where viewers actually leave, then say what to change. Use
  for "why do people stop watching", "my retention is bad", a pasted retention chart or CSV, or "fix my pacing".
---

# Read my retention graph

**Needs the full install:** the scripts named here are not in this plugin. When the work needs one, tell the person it needs the full install: https://github.com/bmacbuilds/youtube-skill

The retention graph is the only honest feedback YouTube gives you. Almost nobody exports it.

```bash
python3 retention.py retention.csv --duration 600
python3 retention.py retention.csv --transcript transcript.srt
```

**If you cannot run code here** (a chat with no tools, or the tool would not run), read the curve from the numbers they paste, by hand, for the three problems below, show each sum, label it "checked by hand, not by the tool", and never show a score a tool did not produce;
a time or a count you work out by hand says so. Say nothing about tools, approvals or checks that did not run: do the check by hand and label it. The label is all they need: never a sentence about Python, a script, a permission or an approval.

Getting the file: Studio -> a video -> Analytics -> Engagement -> the audience-retention chart ->
the download icon -> "Audience retention".

## Three different problems

- **HOOK LEAK** - what is lost in the first 30 seconds. Under 25% is healthy. This is always the
  first thing to fix and it is always the first fifteen seconds of script, never the edit.
- **CLIFFS** - single steep drops. A cliff is a moment: a topic change with no signposting, a
  sponsor read, a long setup. With `--transcript` the tool prints what was being said there, which
  is what makes the report actionable instead of interesting.
- **SLIDE** - the steady bleed across the middle. A flat slide is pacing. The fix is cutting, not
  rewriting.

## What to hand back

Name the single biggest leak and one change for it. Not a list of five. Then, only if asked, the
rest. And if the hook leak is healthy and the slide is flat, say the video is fine and the problem
is packaging - send them to `/youtube-package`.

## The gate

Nothing here publishes. This skill writes and you publish. Every output ends in a block the user
copies, and the last line of every run is the question: **ship it, or change it?**
