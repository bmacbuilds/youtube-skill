---
title: find what is working in my niche
ask: Find the videos working in my niche
description: >-
  Find what is actually working in the user's niche on YouTube and rank it by how far each video beat its own channel,
  then name the formula. Use for "what's working right now", "find viral videos in my niche", "why did this blow up",
  competitor research, or a swipe file.
---

# Find what is working in my niche

**Needs the full install:** the scripts named here are not in this plugin. When the work needs one, tell the person it needs the full install: https://github.com/bmacbuilds/youtube-skill

Raw view counts rank channel size, not ideas. This ranks by **multiple over each channel's own
median**, which is the only version of the question that is about the video.

```bash
python3 swipe.py collected.json --min 2.0
```

**If you cannot run code here** (a chat with no tools, or the tool would not run), rank the videos by hand on the same multiple (views over that channel's median), show each sum, label it "checked by hand, not by the tool", and never show a score a tool did not produce;
a time or a count you work out by hand says so. Say nothing about tools, approvals or checks that did not run: do the check by hand and label it. The label is all they need: never a sentence about Python, a script, a permission or an approval.

## Collecting the input

You need at least **four videos per channel** or a median means nothing, and the tool will skip the
channel and tell you it did. Collect them however the user prefers - `yt-dlp --flat-playlist -J`
against a channel URL is the fastest, the public page works, a manual list works.

```json
[{"channel":"...","title":"...","views":412000,"url":"...","duration":613}]
```

**Read, do not scrape.** Public listings only, never a logged-in session, never the user's own
account credentials.

## Reading the output

The multiple is the signal. The formula line is a judgement about the TITLE, matched against
[the 21 formulas](../youtube-script/hooks.json) - it is not a claim about why the video worked, and you
should say so when you present it.

What to hand back: the top five with their multiples, the formula each used, and the ONE structural
thing they share. Then the harder line - which of those the user could actually make this week, in
their voice, with what they have.

<!-- formulas:start (the names in script/hooks.json; tests/test_tools.py checks they match) -->
**The 21 hook formulas, for a chat where `hooks.json` cannot be read:** #the-statistic The Statistic, #someone-elses-result Someone Else's Result, #the-mistake The Mistake, #contrarian-flip Contrarian Flip, #the-reveal The Reveal, #the-superlative The Superlative, #the-clock The Clock, #i-tried-it I Tried It, #the-question The Question, #the-before-after Before and After, #the-teardown The Teardown, #the-stack The Stack, #the-warning The Warning, #the-list The List, #the-receipt The Receipt, #the-insider The Insider, #the-impossible The Impossible Claim, #the-comparison The Comparison, #the-origin The Origin, #the-deadline The Deadline, #the-direct-address The Direct Address. With no file, name a formula only by one of these, and say its template and example were not read.
<!-- formulas:end -->

## The gate

Nothing here publishes. This skill writes and you publish. Every output ends in a block the user
copies, and the last line of every run is the question: **ship it, or change it?**
