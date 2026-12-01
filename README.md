# Dotfiles

My macOS setup, built around Neovim, Zsh, tmux, and a Dvorak keyboard, managed with [yadm](https://yadm.io) so every file stays at its normal path under `$HOME`.

It's a personal config, not a framework. Borrow whatever's useful; the pieces below are the ones most worth a look.

## Theme: Harbor Night

A custom low-glare dark palette with a periwinkle accent and muted accent colors, applied across Alacritty, Neovim, tmux, Zsh, delta, lazygit, Hammerspoon, Firefox, and Claude Code.

![Harbor Night in Neovim](.github/assets/harbor-night-nvim.png)

![Harbor Night palette](.github/assets/harbor-night-palette.svg)

Where it's defined:

- Terminal palette: [`.config/alacritty/alacritty.toml`](.config/alacritty/alacritty.toml)
- Neovim: a recolor of [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim) (tokyonight-night) in [`.config/nvim/lua/config/plugins/theme.lua`](.config/nvim/lua/config/plugins/theme.lua)
- Claude Code: [`.claude/themes/harbor-night.json`](.claude/themes/harbor-night.json)

## Highlights

**Neovim** ([`.config/nvim`](.config/nvim)): lazy.nvim, LSP with blink.cmp, Telescope, Treesitter, conform, and nvim-lint. Prose gets grammar and spell checking through ltex, with a loose mode for notes that hides warnings on likely proper nouns ([`ltex-filter.lua`](.config/nvim/lua/config/ltex-filter.lua)).

**tmux sidecar** ([`scripts/sidecar.rs`](scripts/sidecar.rs)): a group of panes that follows you from window to window and keeps its layout, with toggles to maximize either side. Written in Rust, wired up in [`sidecar.conf`](.config/tmux/sidecar.conf).

**tmux slots** (experimental, [`scripts/slot`](scripts/slot)): a simpler take on the sidecar in one window. Each pane gets a letter, and a key pair mirrored across both hands for Dvorak brings it into its column, zooms it, or splits it in; hidden panes wait in a stash session. A small shell script, wired up in [`slots.conf`](.config/tmux/slots.conf), with a key reference in [`README-slots.md`](.config/tmux/README-slots.md). One line in `tmux.conf` picks slots or the sidecar.

**Hammerspoon** ([`.hammerspoon/init.lua`](.hammerspoon/init.lua)):

- Hyper-key pickers: one combo opens a hint panel of sub-keys, each mirrored on the other hand for Dvorak, with fuzzy search across every picker
- A floating 24-hour clock with an optional countdown slot
- A focus border for Firefox when more than one window is open

**Scripts** ([`scripts/`](scripts)): small tools such as `ct` (terminal countdown timer), `msgs` (read iMessages with contact names, read-only), and `ytt` (save a YouTube transcript).

**Firefox** ([`.config/firefox`](.config/firefox)): a [`userChrome.css`](.config/firefox/chrome/userChrome.css) that gives the default theme Harbor Night bars and hides the vertical tabs and the top bar until hovered, with the tabs as a narrow, icon-only strip (Firefox's collapsed sidebar). CSS can't listen for keys, so `⌃U` pins both bars by reusing Firefox's own Open Tabs panel as the switch; the panel itself is never drawn. [`user.js`](.config/firefox/user.js) turns that on and holds my profile preferences, curated by hand rather than copied from `prefs.js`. Both are symlinked into the profile (commands at the top of `user.js`), and Firefox reapplies `user.js` on every start, so a setting changed in the UI reverts unless it's changed there too.

**Browser** ([`browser/`](browser)): Surfingkeys config, extension lists, and bookmarklets. Each bookmarklet `.js` file is the one-line `javascript:` URL to paste into a bookmark (`pbcopy < browser/invert-colors.js`). `invert-colors.js` inverts the page but leaves images alone; `invert-colors-including-images.js` inverts everything.

## Browser Control for Coding Agents

Agents drive my real, signed-in browser from the shell, so they can read pages that need a login.

**Firefox (main):** [`firefox-cli`](https://github.com/respawn-llc/firefox-cli) (global npm package) plus a Firefox extension that pairs with it. Its agent skill is installed for Claude Code with [`skills`](https://skills.sh):

```sh
npx skills@latest add respawn-llc/firefox-cli -g -a claude-code -s firefox-cli -y
```

`firefox-cli doctor` checks the extension connection. Approving the pairing gives anything that can run `firefox-cli` full control of the Firefox session, including cookies and signed-in sites.

**Chromium alternative (documented, not installed):** Google's [Chrome DevTools CLI](https://developer.chrome.com/docs/devtools/agents/cli) is the `chrome-devtools` command from the `chrome-devtools-mcp` npm package (Apache-2.0). Commands go to a background daemon that drives Chrome over the DevTools Protocol. By default `chrome-devtools start` launches its own headless Chrome with a temporary profile. To use the signed-in profile instead, it attaches to the running Chrome (Chrome 144+):

```sh
npm i -g chrome-devtools-mcp@latest
# enable chrome://inspect/#remote-debugging, then approve Chrome's prompt
chrome-devtools start --autoConnect
chrome-devtools list_pages
chrome-devtools take_snapshot 1
# Claude Code skill (re-copy after each update)
cp -R "$(npm root -g)/chrome-devtools-mcp/skills/chrome-devtools-cli" ~/.claude/skills/
```

Compared with `firefox-cli`, it adds DevTools features (console, network, performance traces, Lighthouse), and it runs alone or attaches to a browser without an extension. Its usage statistics are on by default (`--usageStatistics=false` or `CHROME_DEVTOOLS_MCP_NO_USAGE_STATISTICS=1` turns them off).

## Dependency Tracking

Installed tools are recorded in plain-text lockfiles in [`packages/`](packages) (`pipx-packages.txt`, `global-npm-packages.txt`, `cargo-packages.txt`, `rust-toolchains.txt`, `bob-versions.txt`, `go-version.txt`, `agent-skills.txt`), plus `lazy-lock.json` for Neovim plugins, so diffs show exactly what changed and when. Homebrew no longer supports macOS 13, so newer tools come from pipx, npm, cargo, or direct binary downloads.

[`packages/archive/`](packages/archive) holds snapshots that are no longer maintained: the `brew-*.txt` lists, and `vscode-extensions.txt` from before I moved to Neovim. The VS Code settings under `Library/Application Support/Code/User/` are kept for the same reason.

Weekly maintenance is one command, `wua`, defined in [`.aliases`](.aliases):

- `wup` updates lazy.nvim plugins, pipx, global npm packages, rustup, bob, and agent skills installed with `npx skills`
- `wl` regenerates the lockfiles
- `wuta` commits and pushes any lockfile changes

## Installation

To try the whole setup on a fresh Mac (back up your own dotfiles first):

```sh
yadm clone https://github.com/evwalt/dotfiles.git
```

Most people will get more out of copying individual files.

## License

[ISC](LICENSE)
