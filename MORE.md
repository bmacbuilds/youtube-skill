# YouTube

**Eleven commands that run your YouTube channel with you: scripts with a scored hook, the title and thumbnail as one pair, an edit list from your transcript, where viewers leave, Shorts, descriptions, chapters, your week and your comments. It writes; you upload.** Free and open source, for Claude and ChatGPT. Version 1.5.2.

No sign-up, no install and nothing sent to us.

`/youtube` is the whole skill, so you don't need to remember the commands. Each command also works on its own, and
the table links each one's own instructions.

<!-- directory:start (written by scripts/sync.py) -->
| What it does | Ask for | Command | Its instructions |
| --- | --- | --- | --- |
| **Write a video script** | Write a script for my next video | `/youtube-script` | [script](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-script/SKILL.md) |
| **Write the title and thumbnail** | Write my title and thumbnail | `/youtube-package` | [package](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-package/SKILL.md) |
| **Find the cuts in a recording** | Find the cuts in my recording | `/youtube-edit` | [edit](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-edit/SKILL.md) |
| **Reply to my comments** | Reply to my YouTube comments | `/youtube-comment` | [comment](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-comment/SKILL.md) |
| **Plan my uploads** | Plan my week on YouTube | `/youtube-plan` | [plan](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-plan/SKILL.md) |
| **Find what is working in my niche** | Find the videos working in my niche | `/youtube-viral` | [viral](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-viral/SKILL.md) |
| **Read my retention graph** | Tell me where viewers leave | `/youtube-retention` | [retention](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-retention/SKILL.md) |
| **Find the Shorts in a long video** | Find the Shorts in my video | `/youtube-shorts` | [shorts](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-shorts/SKILL.md) |
| **Write the description and tags** | Write my description and tags | `/youtube-seo` | [seo](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-seo/SKILL.md) |
| **Write my chapters** | Write chapters from my transcript | `/youtube-chapters` | [chapters](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-chapters/SKILL.md) |
| **Audit my channel** | Audit my channel | `/youtube-audit` | [audit](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/youtube-audit/SKILL.md) |
<!-- directory:end -->

## Install, update and remove

To start without installing, you can share the link with Claude or ChatGPT: that way is tried in each on the day this
release is published. Install YouTube to have `/youtube` ready in Claude Code, or keep it in the Claude app.

To hear about new versions, choose **Watch**, then **Custom**, then **Releases** at the top of
[the repository](https://github.com/bmacbuilds/youtube-skill). A star helps other people find it.

<details>
<summary><b>Claude Code plugin</b></summary>

Type these two lines in Claude Code:

```text
/plugin marketplace add bmacbuilds/youtube-skill
/plugin install youtube@youtube-skill
```

Then type `/youtube`. If another skill already uses that name, type `/youtube:youtube` instead.

**Update:** `claude plugin update youtube@youtube-skill`. **Remove:**
`claude plugin uninstall youtube@youtube-skill`. Nothing you made with it is ever touched.

</details>

<details>
<summary><b>Install script (Mac, Linux, Windows)</b></summary>

**Mac or Linux.** Paste this into Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/youtube-skill/v1.5.2/install.sh | bash
```

**Windows.** Paste this into PowerShell:

```powershell
irm https://raw.githubusercontent.com/bmacbuilds/youtube-skill/v1.5.2/install.ps1 -OutFile "$env:TEMP\youtube-install.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\youtube-install.ps1"
```

You can read the [Mac and Linux installer](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/install.sh) or the
[Windows installer](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/install.ps1) first. Each adds YouTube's own folders to
your Claude Code skills and changes nothing else, and never replaces a skill that is not YouTube without asking you.

Then open Claude Code and type `/youtube`.

**Update** to this version, 1.5.2 (Mac or Linux):

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/youtube-skill/v1.5.2/install.sh | bash -s -- --update
```

On Windows, add ` -Update` to the end of the Windows install line.

**Another skill already uses `/youtube`?** Install YouTube as `/bmac-youtube` instead:

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/youtube-skill/v1.5.2/install.sh | bash -s -- --name bmac-youtube
```

On Windows, add ` -Name bmac-youtube` to the end of the Windows install line.

**Remove it.** Nothing you made with it is ever touched.

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/youtube-skill/v1.5.2/uninstall.sh | bash
```

On Windows, run [uninstall.ps1](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/uninstall.ps1) the same way as the installer.

</details>

<details>
<summary><b>Copy the folders</b></summary>

```bash
git clone https://github.com/bmacbuilds/youtube-skill.git
mkdir -p ~/.claude/skills && cp -R youtube-skill/youtube youtube-skill/youtube-* ~/.claude/skills/
```

To use it in one project only, copy the same folders into that project's `.claude/skills/` folder instead.

**Update:** copy them again from the newest release. **Remove:** delete the `youtube` folders.

</details>

<details>
<summary><b>Keep it in the Claude app</b></summary>

Claude can't save a skill to your account by itself, so you add it once:

1. Download [youtube.zip](https://github.com/bmacbuilds/youtube-skill/releases/download/v1.5.2/youtube.zip).
2. In Claude, open **Customize → Skills → Upload** and choose that file.

On a phone, you can instead start a new chat, paste that link, say "Download this and install it as a skill",
then tap Save. It does not update itself: to update it, do the same with the newest youtube.zip. To remove it,
delete it in Claude's skill settings.

</details>

<details>
<summary><b>Keep it in ChatGPT</b></summary>

On a ChatGPT Business, Enterprise, Healthcare or Edu plan, ChatGPT takes the same youtube.zip: open **Plugins**, the
**Skills** tab, then **Add → Upload from your computer**, and choose the file. ChatGPT checks it first; most skills
are ready right away. OpenAI does not offer skill uploads on Free, Plus or Pro yet ([OpenAI's page](https://help.openai.com/en/articles/20001066-skills-in-chatgpt)): there,
paste this page's link into a new chat whenever you want YouTube.

</details>

## The rules it follows

- **It never publishes.** It writes; you upload, comment and send every word yourself.
- It reads public pages only. It never signs in to your account and never asks for your password.
- It never makes up a number, a result or a source. Where it needs one you have not given, it asks or leaves
  `{{your number}}`.
- It never shows a score its tools did not work out, and says when a figure was worked out by hand.
- It asks before it installs anything, and says what and where.
- It stops only what it started.
- You create every account and key. It never types a password or a card.

## What it runs, sends and fetches

- **Runs:** in Claude Code, your AI runs the skill's six small Python 3 helpers on the computer it works on: the hook
  scorer, the title checker, the dead-air finder, the swipe file builder, the retention reader and the chapter
  checker. They need nothing installed but Python 3. In a chat app that cannot run code, your AI does the same checks
  by hand and says so.
- **Keeps:** your voice profile as one small file in `~/.claude/youtube/` on your computer, or in your chat where
  there are no files.
- **Sends:** nothing to us. YouTube has no server, no account, no analytics and no tracking. What you type goes only
  to the AI app you use, as it always does.
- **Fetches:** when you start it from the link, your AI app opens this repository's files on GitHub. The
  install script downloads the release from GitHub. The skill's own helper scripts make no network
  requests. `/youtube-viral` reads public video listings only when you ask.

## Free and open source

Built by **[Brian MacDonald](https://github.com/bmacbuilds)**. [MIT license](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/LICENSE) · [Third-party notices](https://github.com/bmacbuilds/youtube-skill/blob/v1.5.2/NOTICE)

YouTube is free. Any usage limits or plan requirements are those of the AI app you use. This project is not
affiliated with Anthropic or OpenAI; Claude and ChatGPT are trademarks of their owners.

## More free skills

The same author's other free skills, each in its own repository, for Claude and ChatGPT unless it says otherwise.

- **[App Cloning](https://github.com/bmacbuilds/app-cloning-skill)**: Turns an idea, an app you like, or screenshots into a working, tested first version.
- **[Builder](https://github.com/bmacbuilds/builder-skill)**: Builds an AI agent for a real business, right in your Claude chat, tested on the business's own example.
- **[Closer](https://github.com/bmacbuilds/closer-skill)**: Runs a small sales team: leads from public listings, cold email drafted for your yes, follow-ups, proposals and the forecast.
- **[Founder](https://github.com/bmacbuilds/founder-skill)**: Tests a business before you launch it: a board, simulated buyers, pricing, a CFO and a business plan with a verdict.
- **[Funder](https://github.com/bmacbuilds/funder-skill)**: Takes a startup from idea to a funded round: market size, the model, the plan and deck, and investors ranked by fit.
- **[Instagram](https://github.com/bmacbuilds/instagram-skill)**: Runs your Instagram with you: reels, captions, carousels, stories, your week, comments and DMs. It writes; you post.
- **[LinkedIn](https://github.com/bmacbuilds/linkedin-skill)**: Runs your LinkedIn with you: posts in your own voice, comments, replies, your profile, carousels and DMs.
- **[Owner](https://github.com/bmacbuilds/owner-skill)**: Helps run a small business: cash and payroll, bills, invoices, the month-end close, leads, contracts and hiring; nothing sent without your yes.
- **[Reel Editor](https://github.com/bmacbuilds/reel-editor-skill)**: Turns a video of yourself talking into a finished vertical reel, with captions in your own words.
- **[Trader](https://github.com/bmacbuilds/trader-skill)**: Trading research and hypothetical planning in Claude Code, with paper orders only, never live. Not investment advice.
