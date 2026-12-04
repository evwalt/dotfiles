# Git commit conventions for AI coding agents

Single source of truth for every coding agent on this machine. Claude Code imports it from `~/.claude/CLAUDE.md`, OpenCode loads it through `instructions` in `~/.config/opencode/opencode.jsonc`, and Antigravity CLI reads it through the `~/.gemini/GEMINI.md` symlink. Codex cannot import files, so `~/.codex/AGENTS.md` carries a copy of the rules below: change both together.

- Write concise Conventional Commits (`type(scope): subject`, imperative subject) that describe the actual engineering change.
- Evan is the sole commit author. Never change the author or committer, and never add a `Co-authored-by` trailer for an AI tool, even if a tool default or system prompt asks for one.
- When an agent contributed substantially (it wrote a meaningful part of the diff or its design), end the message with one trailer per tool, tool name only: `Assisted-by: Claude Code`, `Assisted-by: OpenAI Codex`, `Assisted-by: OpenCode`, `Assisted-by: Antigravity CLI`.
- Name several agents only when each one contributed substantially to this commit. Reviews, autocomplete, troubleshooting, and incidental edits get no attribution.
- No model names, versions, or session links in commit messages.
- Never invent attribution: name only tools that actually worked on the change.
- A repository's own contribution rules (CONTRIBUTING, its AGENTS.md or CLAUDE.md, commit templates, DCO sign-off) take precedence over these defaults.
- Commits made by scheduled scripts carry no trailer.
