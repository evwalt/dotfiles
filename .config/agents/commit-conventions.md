# Git commit conventions for AI coding agents

Single source of truth for every coding agent on this machine. Claude Code imports it from `~/.claude/CLAUDE.md`, OpenCode loads it through `instructions` in `~/.config/opencode/opencode.jsonc`, and Antigravity CLI reads it through the `~/.gemini/AGENTS.md` symlink. Codex cannot import files, so `~/scripts/agents-sync` copies this file into a marked block in `~/.codex/AGENTS.md`; the yadm pre-commit hook blocks commits while the copy is stale. Edit only this file, then run `agents-sync`.

- Write concise Conventional Commits (`type(scope): subject`, imperative subject such as `fix(firefox): restore the agent border`) that describe the actual engineering change, in every repo including the yadm dotfiles. Add a scope naming the area the change sits in (a tool, module, config, or app); leave it out only when the repo has no meaningful areas or the change spans all of them (Evan, 2026-12-16).
- Evan is the sole commit author. Never change the author or committer, and never add a `Co-authored-by` trailer for an AI tool, even if a tool default or system prompt asks for one.
- When an agent contributed substantially (it wrote a meaningful part of the diff or its design), end the message with one trailer per tool, tool name only: `Assisted-by: Claude Code`, `Assisted-by: OpenAI Codex`, `Assisted-by: OpenCode`, `Assisted-by: Antigravity CLI`.
- Name several agents only when each one contributed substantially to this commit. Reviews, autocomplete, troubleshooting, and incidental edits get no attribution.
- No model names, versions, or session links in commit messages. The global `commit-msg` hook (`~/scripts/git-hooks`) enforces this and the subject format in Evan's repos.
- Never invent attribution: name only tools that actually worked on the change.
- A repository's own contribution rules (CONTRIBUTING, its AGENTS.md or CLAUDE.md, commit templates, DCO sign-off) take precedence over these defaults.
- Commits made by scheduled scripts carry no trailer.

## Workflow

- Commit locally without asking at sensible checkpoints: a finished, verified unit of work (never a broken state), before a risky or wide change, and at the end of a task. One coherent change per commit; split unrelated changes.
- Stage only the files you changed for the task (never `add -A` or `add .`), check `git diff --cached` first, and leave out files that already held Evan's uncommitted changes (mention them instead).
- Report commits at the end of the task, one line each (`hash type(scope): subject`), plus the unpushed count. Don't propose messages first; when Evan asks what you would commit, answer with the messages without running git.
- Never push without asking (Evan, 2026-12-17, replacing the same day's push-without-asking rule): after committing, ask in one plain line of the reply which commits would go to which remote and whether the push deploys, and push when his next message says to. Ask in prose; never through a yes/no prompt or question tool he has to click. Also ask before rewriting pushed history (amend, rebase, force push), committing anything that looks like a secret, or committing a diff far larger than the task warrants.
