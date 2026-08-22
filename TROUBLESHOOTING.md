# Troubleshooting

This file covers only the problems that live BETWEEN the pieces. Each piece owns its own deeper guide: `ai-memory-vault/TROUBLESHOOTING.md`, `backtalk/TROUBLESHOOTING.md`, `barehands/TROUBLESHOOTING.md`, `ai-visualizer/TROUBLESHOOTING.md`.

## I closed the window in the middle of setup

Nothing is lost. Open a new terminal (PowerShell on Windows) and go back to
the toolbox folder. For Claude, run:

```
claude --continue
```

For Codex, run `codex resume` and choose the recent setup thread. Tell it “we
got cut off, keep going with setup.” If no session is available, run the
installer provider again with `claude "set me up"` or `codex "set me up"`.
The wizard discovers completed work and continues.

## The install command opened Claude Code, but it acts like nothing's there

Then the download step failed before Claude Code started, and the error is in your terminal scrollback, right above where Claude opened. Type `/exit`, scroll up, and read it. On a Mac, a "developer tools" dialog may be waiting for an Open/Install click (that installs git; click Install and paste the command again). On Windows the command downloads a zip and needs no git, so a failure there is usually network. Fix what the message says, then paste the install command again.

## Windows says "claude is not recognized," or the Claude Code install "isn't doing anything"

Both are the same story. The Claude Code installer on Windows (the [start page](https://jaredrhod.com/start) command) downloads about 330 MB and prints nothing while it does: no progress bar, just a blinking cursor, for a few minutes, longer on slow wifi. People close the window because it looks dead, and then nothing is installed, so the next paste says `claude` is not recognized. Paste the start page command again and leave the window alone until it prints "Installation complete!" and then "All set." Then come back here and paste the install command again. It is safe to re-run: it skips the download it already did.

## The Mac says "xcrun: error: invalid active developer path"

Your Mac is missing Apple's Command Line Tools, which git needs. One command fixes it: run `xcode-select --install` in the same terminal, click Install on the popup, wait the few minutes it takes, then paste the install command again. This also shows up on Macs that recently upgraded macOS, because the upgrade can clear the tools; the same command puts them back.

## Claude opened a welcome screen (or asked me to log in) instead of setting up

Then this is your first-ever launch of Claude Code, and it runs its own one-time setup before anything else can happen: pick a text style, choose "Claude account with subscription" as the sign-in method (not the Console option, that's pay-per-use developer billing), and log in through your browser. Your "set me up" from the install command didn't survive that detour. No harm done: once you're signed in, paste the install command again and the wizard starts talking.

## The face sits at idle while the voice talks

The wiring is one config line, plus a restart. Check both:

1. `ai-visualizer/ai-visualizer.json` should have `"bus_dir"` pointing at your backtalk folder. (The same wire can run from the other side instead: `"signals_dir"` in the selected provider's backtalk config. One direction, not both.)
2. Restart the visualizer server after any config change (Ctrl-C the stack, run start.sh again). Config edits only take effect on restart.

While the agent speaks, the backtalk folder should contain fresh `.voice_state` and `.voice_waveform` files. If they are not appearing, the problem is on the voice side; work backtalk's own guide.

## The greeting doesn't speak on launch

The greeting lives in `backtalk/backtalk-claude.json` or
`backtalk/backtalk-codex.json`. If it is missing or empty, that provider starts
silently by configuration.

## start.sh says a piece is starting but nothing appears

- The face opens a browser tab automatically. If no tab appears, open `http://127.0.0.1:8790/` yourself.
- The hands never open a tab automatically (the camera page should be opened deliberately): `http://127.0.0.1:8794/` in Chrome.
- Two stacks can't run at once. If a port is already busy from an earlier session, Ctrl-C the old terminal or close it, then start again.

## My agent forgot who it is

Claude's identity lives in its configured brain home's `CLAUDE.md`; Codex's
lives in `AGENTS.md`. Shared mode points both at one brain home, while
independent mode uses two paths. Check `agent_dir` in the matching backtalk
config, then open that provider in exactly that folder.

## I moved my agent folder somewhere else

Everything is wired with paths, so a move breaks the wires. Open Claude or
Codex in the toolbox folder and ask it to read `fullstack-agent.md` and re-run
the wiring phase. Rewiring touches only config paths.

## Updates

`./fullstack-agent/update.sh` pulls every piece. Your instruction files,
vaults, notes, and provider configs are user-owned, so updates do not replace
them. If git reports a config conflict, keep the user's version.
