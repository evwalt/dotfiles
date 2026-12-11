# Machine, notes, and personal tools for AI agents

Shared by every agent on this machine, loaded like `writing.md`. Edit only this file, then run `agents-sync`.

## Personal notes (jots)

I often do planning, note-taking, and temporary clipboard-style writing in `~/Library/CloudStorage/Dropbox/docs/notes/productivity-personal/jots.md`. When I refer to my notes, jots, plans, or "what I wrote down", look there. Treat it as my scratch file: read it freely, but do not edit it unless I explicitly say "jots.md" or "my jots".

Shorthand: `j` is `jots.md` and `jc` is `jots-claude.md`.

`jots-claude.md` in the same folder is for three things only:

1. Something I ask to have written there ("jc", "put it in jc", `/agenda`).
2. Reply drafts that can't go in Gmail.
3. One `Open list` entry (deadlines, replies owed, waiting items). Replace it in place when it changes; never add a second one.

Everything else stays in chat, or goes to the repo file it belongs to (an application folder, `profile/`, `PLAN.md`, a project's notes). Do not add plans, analyses, or status summaries to jc unasked. Entry format: see `~/.config/agents/writing.md`. Don't rewrite earlier entries except one you wrote this session or the Open list. I prune it myself.

## Reminders app

Never modify anything in the Reminders app (create, edit, complete, move, delete, reschedule) without checking with me first and getting an explicit go-ahead, and double-check the exact change with me before applying it. Reading is fine, but prefer a read-only copy of the database over scripting the app, which is slow and can fail.

## Dictionaries

When I ask to add a word to the dictionaries, add it, in alphabetical position, to both: `~/.config/ltex/ltex-dictionary.lua` (yadm private) and `~/.config/codebook/codebook.toml` (yadm private). Nvim's own spellfile `~/.config/nvim/spell/en.utf-8.add` (yadm public) is separate; only touch it if I name it. Say which repo each file lives in when proposing commits.

## Machine environment

- macOS 13.7 (Ventura). Homebrew no longer supports this macOS version, so do not install or upgrade anything with `brew`.
- Prefer `npx`, project-local tools, or a direct binary download (existing example: `~/.local/bin/stripe`).
- Ask before installing any global tool, and never run `brew upgrade` or otherwise touch the existing Homebrew packages.
- For login flows (`neonctl auth`, `wrangler login`, `stripe login`), start the flow and let me approve it in the browser. Never enter credentials, and never print tokens or API keys.

## Dotfiles (yadm)

Two yadm repos track files in the home directory. The work tree is `$HOME`, so use absolute or `~` paths and run from any directory.

Which repo owns each path, and the hook and daily history commit that enforce it: `~/.config/yadm/ownership.md`. Read it before any yadm commit.

- Public (`git@github.com:evwalt/dotfiles.git`): nvim, shell aliases, editor settings, dependency lockfiles. Command: `yadm ...`
- Private (`git@github.com:evwalt/dotfiles-private.git`): `~/.claude/CLAUDE.md`, `~/.claude/settings.json`, Claude history, anything personal or sensitive. Command: `yadm-private ...` (script in `~/.local/bin`, works in non-interactive shells).
- Never store a command in a shell variable (`Y="yadm --yadm-dir ..."; $Y add`): zsh does not word-split it, so it fails with exit 127.
- Commit and push per `commit-conventions.md`. If it is unclear which repo a file belongs in, ask. Never add secrets, `.env*` files or tokens to either repo, including the private one.
