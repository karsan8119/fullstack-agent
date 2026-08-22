# fullstack-agent

**Runs on:** Claude Code, Codex, or both. Dual mode keeps the two brains
independent: separate SDKs, instructions, models, approvals, conversations,
resume files, and logs. They share only the body layers you choose.

Not an agent that writes full-stack code. **An agent that HAS a full stack: memory, voice, and face, plus an optional set of hands.** This repo assembles my whole setup on your machine in one guided conversation, and when it finishes, your screen is a living circuit board with your agent's name on the chip, and it speaks first:

> "Hello [you], what are we working on today?"

[![Watch the tour: My Jarvis AI Assistant, free on GitHub](https://img.youtube.com/vi/FiOTrxq9ckM/maxresdefault.jpg)](https://www.youtube.com/watch?v=FiOTrxq9ckM)

**Nine minutes shows you everything you're about to get** (the voice, the face, the memory, and the hands): the tour video above, straight from my own desk.

That's not a demo clip. That's minute one.

## What you get

Four pieces, each its own open repo, each excellent alone, assembled here into one agent:

- **The mind: [ai-memory-vault](https://github.com/karsan8119/ai-memory-vault).** A real, persistent memory built on plain text files your AI reads and writes. Claude and Codex may share one vault or use separate vaults.
- **The mouth: [backtalk](https://github.com/karsan8119/backtalk).** Hold a key, talk out loud, and the selected Claude or Codex brain answers through your speakers. Kokoro is the installed on-device voice. The Chatterbox Nano adapter remains experimental until its flagged upstream dependency is reviewed.
- **The face: [ai-visualizer](https://github.com/jaredrhod/ai-visualizer).** Full-screen visualizers that idle, listen, think, and speak in sync with the real conversation. Four faces ship, including the living circuit board from my videos.
- **The hands, the optional extra: [barehands](https://github.com/jaredrhod/barehands).** Move notes and images around your screen with your bare hands through your webcam. No headset, no controllers. Opens in its own window instead of the face. Take it now or add it later by running the same install again.

Every piece is optional. The wizard asks which ones you want and explains each in plain English before you decide.

For the next face layer, see [PHASE_2_AVATAR.md](PHASE_2_AVATAR.md): local
WebGL/3D first, with an optional remote NVIDIA photoreal backend later. Raw
LivePortrait/Kling is deliberately not coupled to either brain.

## Install

You need at least one signed-in coding agent: Claude Code or
[Codex CLI](https://developers.openai.com/codex/cli). Mac and Linux also use
git. Windows setup can install git during the wizard.

Choose the brain that should run the installer. You can add the other one in
the interview.

Mac and Linux:

```
mkdir -p ~/my-agent && cd ~/my-agent && git clone https://github.com/karsan8119/fullstack-agent && cd fullstack-agent && claude "set me up"
```

Or with Codex:

```bash
mkdir -p ~/my-agent && cd ~/my-agent && git clone https://github.com/karsan8119/fullstack-agent && cd fullstack-agent && codex "set me up"
```

Windows (PowerShell):

```
New-Item -ItemType Directory -Force -Path $HOME\my-agent | Out-Null; cd $HOME\my-agent; if (-not (Test-Path fullstack-agent)) { Invoke-WebRequest https://github.com/karsan8119/fullstack-agent/archive/refs/heads/main.zip -OutFile fsa.zip; Expand-Archive fsa.zip . -Force; Rename-Item fullstack-agent-main fullstack-agent; Remove-Item fsa.zip }; cd fullstack-agent; codex "set me up"
```

(The Windows command downloads the toolbox as a zip so it works before git
is installed. To use Claude as the installer instead, replace `codex` in the
last command with `claude`.)

The selected coding agent opens with the installer already talking. The
wizard asks whether you want Claude, Codex, or both; whether dual brains share
an identity/memory or stay separate; which body pieces you want; and which
local voice to install. It does the installing, configuring, and wiring.

## Already built some of this?

Then you're exactly who this was designed around. If you set up a memory vault, a voice system, or a visualizer before, including the ones my old prompts had your AI hand-build, the wizard adopts before it installs:

- **Your agent's identity and your vault are yours.** Found, kept, never rebuilt, never moved. No questions you already answered.
- **Hand-built voice lines and visualizers get honestly replaced**, because these repos carry a year of fixes and keep improving with a `git pull`, while a hand-built version is frozen the day it was written. Your old build stays on disk, untouched. Nothing you made is ever deleted.
- **Except your visualizer scene, which gets promoted.** If your AI built you a custom scene back then, the wizard copies it into the visualizer's gallery as your own face, sitting right beside mine.

## After setup

- **Use your agent:** the wizard leaves provider-labelled shortcuts on your Desktop. **Chat** opens the chosen typed brain. **Talk** starts that brain with the voice and face. **Barehands** starts that brain with the voice and hands board. From a terminal, use `fullstack-agent/start.sh voice claude` or `fullstack-agent/start.sh voice codex` (same arguments on Windows).
- **Something broken or confusing? Ask your agent to fix it.** Seriously. Open the chat and describe the problem. Every repo here ships a troubleshooting guide written for your agent to read, and your agent is instructed during setup to do the fixing itself. This is the part everyone finds out late: you never have to debug this stack yourself.
- **Update everything:** `./fullstack-agent/update.sh` (Windows: `fullstack-agent\update.bat`). Your files live outside the repos, so updates never touch who your agent is or what it remembers.
- **Daily habit:** open each coding agent in its configured brain folder. Shared mode points both at one home; independent mode gives each its own.

## The fine print that matters

- The wizard never deletes, overwrites, or moves anything you built. Replacements retire the old thing in place and say so.
- Your vault stays wherever it already lives. Pieces connect by configuration paths, not by relocation.
- Requirements per piece: the voice needs a mic and about 1 GB of local models on first run; the hands need a webcam and Chrome; the mind and face need nothing but Python 3, which ships with macOS and most Linux. Windows notes live in each piece's own README.
- Cross-piece problems: `TROUBLESHOOTING.md` here. Everything else: each piece's own guide.

## The rest of it

Everything here is free and open, and there is a whole community using it.

- **The videos.** Free series on all of it: https://youtube.com/@jaredrhod
- **The Discord.** Thousands of builders, and the fastest place to get unstuck: https://discord.gg/YSdsqMv3V8
- **Everything else,** free and open: https://jaredrhod.com

## Support

Free to use, and always will be. If this helped you out, you can buy me a coffee:

[![Support me on Ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/jaredrhod)

## License

Copyright (c) 2026 Jared Rhodenizer.

Licensed under the GNU Affero General Public License, version 3 or later (AGPL-3.0-or-later). **Use it in your business, commercially, for free.** Run it, change it, build your workflow on top of it, and charge for the work you do with it. The one rule is that it stays open: if you hand it to someone else, or run a modified version as a service other people use, your version ships under this same license with its source available. Credit me when you build on it. Want it inside a closed-source commercial product? Email license@jaredrhod.com. Full terms are in the LICENSE file and at https://www.gnu.org/licenses/agpl-3.0.html
