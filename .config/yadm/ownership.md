# yadm ownership map

Two yadm repos share `$HOME` as the work tree. Every tracked file belongs to exactly one.

- **Public** (`yadm`, github.com/evwalt/dotfiles): shell and editor config (`.zshrc`, `.aliases`, `.config/nvim`, `.config/tmux`, and other tool configs), `scripts/`, `Library/LaunchAgents/`, `Library/Application Support/` app settings, `browser/`, `packages/`, `.local/shims/`, `.claude/themes/`, `.config/opencode/opencode.jsonc`, `.config/agents/` (shared agent rules such as `commit-conventions.md`), and this file.
- **Private** (`yadm-private`, github.com/evwalt/dotfiles-private): AI tool state and instructions (`.claude/` except `themes/`, `.codex/`, `Codex/`, `.gemini/` (`GEMINI.md` for Antigravity-only rules, `AGENTS.md` symlink to the shared commit conventions), `opencode-history/`), `.ssh/`, `.local/bin/`, the spell dictionaries (`.config/ltex/`, `.config/codebook/`), files marked private (`.config/zsh/private.zsh`, `.config/nvim/lua/config/private/`), and `scripts/ask-chatgpt` (Evan, 2026-12-16).
- **Neither:** `.env*` files, tokens, `auth.json`, and other credentials.

A new file goes public unless it holds personal data, contacts, credentials, or AI history. If unsure, ask Evan.

Enforcement: `~/scripts/yadm-pre-commit`, a git pre-commit hook in both repos, blocks a file tracked by both repos, a private-only path in the public repo, and any `.env*` file. Its `private_only` pattern mirrors the private list above; change both together.

AI history and session files (`.claude/history.jsonl`, `.claude/projects/`, `.codex/history.jsonl`, `.codex/session_index.jsonl`, `.codex/sessions/`, `opencode-history/`) are committed and pushed in one daily batch by `~/scripts/yadm-history-commit` (launchd `com.evan.yadm-history-commit`, 2200). Never stage them with other changes.
