---
title: write my chapters
ask: Write chapters from my transcript
description: >-
  Write YouTube chapters from a transcript, validated against YouTube's own rules so they actually render. Use for
  "add chapters", "timestamps", "break this video into sections".
---

# Write my chapters

**Needs the full install:** the scripts named here are not in this plugin. When the work needs one, tell the person it needs the full install: https://github.com/bmacbuilds/youtube-skill

```bash
python3 chapters.py transcript.srt --target 8
```

**If you cannot run code here** (a chat with no tools, or the tool would not run), check every rule below by hand against the list, label it "checked by hand, not by the tool", and never show a score a tool did not produce;
a time or a count you work out by hand says so. Say nothing about tools, approvals or checks that did not run: do the check by hand and label it. The label is all they need: never a sentence about Python, a script, a permission or an approval.

**From a script, before there is a recording:** one chapter for each beat, in the script's order, the first at
00:00. Work each start time out from the spoken words before it, at 150 a minute, and show the sums. A beat under
10 seconds joins the next one. Say that these times are worked out from the script, and that the real ones come
from the recording: they set them again before they paste the list.

## The rules, which are not optional

A chapter list that breaks any of these silently does not become chapters at all - the block just
sits in the description doing nothing:

- The first entry must be **00:00**.
- There must be **at least three**.
- Each must be **at least 10 seconds** long.

The tool checks all three and tells you when a list is invalid rather than letting you paste it.

## Retitle every line

`chapters.py` finds the BOUNDARIES well - it scores the pauses you actually took by how much the
vocabulary shifts across them. The titles it emits are the topic words, and they are a draft. A
chapter called "Thumbnails Titles Packaging" is a placeholder. Rewrite each one as the promise of
that section, in the user's voice, three to five words.

Chapters are also a retention diagnostic: if a section cannot be named in five words, it is two
sections or it is filler.

## The gate

Nothing here publishes. This skill writes and you publish. Every output ends in a block the user
copies, and the last line of every run is the question: **ship it, or change it?**
