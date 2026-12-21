# Dotfiles

This repository holds my macOS setup, built around Neovim, Zsh, tmux, Hammerspoon, and a Dvorak keyboard. I manage it with [yadm](https://yadm.io) so that every file stays at its normal path under `$HOME`.

I maintain this configuration for my own daily work, and you're welcome to borrow anything useful. The sections below highlight the parts most worth exploring.

## Theme: Harbor Night

A custom low-glare dark palette with a periwinkle accent and muted accent colors, applied across Alacritty, Neovim, tmux, Zsh, delta, lazygit, Hammerspoon, Firefox, BreakTimer, and Claude Code. My site, [evanwalter.dev](https://evanwalter.dev), uses it too, along with a light companion.

![Harbor Night in Neovim](.github/assets/harbor-night-nvim.png)

![Harbor Night palette](.github/assets/harbor-night-palette.svg)

Where it's defined:

- Terminal palette: [`.config/alacritty/alacritty.toml`](.config/alacritty/alacritty.toml)
- Neovim: a recolor of [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim) (tokyonight-night) in [`.config/nvim/lua/config/plugins/theme.lua`](.config/nvim/lua/config/plugins/theme.lua)
- Claude Code: [`.claude/themes/harbor-night.json`](.claude/themes/harbor-night.json)
- BreakTimer: [`config.json`](Library/Application%20Support/BreakTimer/config.json)

## Highlights

**Keyboard:** I type Dvorak on a split [Lily58](https://github.com/kata0510/Lily58) with my own [QMK](https://qmk.fm) keymap. The home row doubles as Ctrl, Alt, and Cmd when held, so my hands stay in place. A thumb key opens a layer that sends Hyper (Ctrl-Alt-Shift-Cmd) with one tap, mirrored on both hands, and those Hyper keys drive the Hammerspoon pickers below.

**Neovim** ([`.config/nvim`](.config/nvim)): lazy.nvim, LSP with blink.cmp, Telescope, Treesitter, conform, and nvim-lint. Prose gets grammar and spell checking through ltex, with a loose mode for notes that hides warnings on likely proper nouns ([`ltex-filter.lua`](.config/nvim/lua/config/ltex-filter.lua)).

**tmux sidecar** ([`scripts/sidecar.rs`](scripts/sidecar.rs)): a group of panes that follows you from window to window and keeps its layout, with toggles to maximize either side. Written in Rust, wired up in [`sidecar.conf`](.config/tmux/sidecar.conf).

**Hammerspoon desktop layer** ([`.hammerspoon/init.lua`](.hammerspoon/init.lua)): a single Lua config that does the work of a launcher, window manager, and status bar, all from the keyboard.

<p>
  <img src=".github/assets/hammerspoon-picker.png" alt="Hammerspoon picker hint panel" width="340" align="top">
  <img src=".github/assets/hammerspoon-search.png" alt="Search panel listing every picker item, command, and Hyper key" width="420" align="top">
</p>

<p>
  <img src=".github/assets/hammerspoon-search-query.png" alt="Search narrowed to seven toggles by the query tog c" width="420">
</p>

- **Hyper-key pickers:** one combo opens a hint panel of sub-keys, each mirrored on the other hand for Dvorak. Toggles show their state inline ("Toggle Clock [shown]").
- **Search and command mode:** fuzzy search across every picker item and Hyper key, and a vim-style `:` prompt with normal and insert modes, counts, and history. It runs any item by name and starts countdown timers (`ct 30m -m "Deep work"`).
- **Window snapping:** Ctrl-Alt layouts for halves, thirds, two-thirds, fourths, and maximize.
- **Shelf:** the Dock's apps as a text strip along the bottom of the screen. Windows resize around it.
- **Desk and Laptop modes:** when the monitors change, a prompt switches the Dock delay, the shelf, and the keyboard layout.
- **Floating clock** with a battery readout and countdown timers. Timers persist across reloads.
- **Firefox extras:** a focus border when more than one window is open, a toggle for the hidden bars, and a history dump when Firefox quits.

**Coding agents** ([`scripts/git-hooks`](scripts/git-hooks)): Git hooks hold every agent to the same commit rules. They reject a subject that isn't a Conventional Commit, and strip AI co-author lines and session links. [`agents-sync`](scripts/agents-sync) keeps shared instructions identical across agents that can't import them, and [`agent-usage`](scripts/agent-usage) shows how much of my Claude Code and Codex limits is left.

**Scripts** ([`scripts/`](scripts)): small tools such as `ct` (terminal countdown timer), `msgs` (read iMessages with contact names, read-only), and `ytt` (save a YouTube transcript).

## Browser

**Firefox UI** ([`.config/firefox`](.config/firefox)): [`userChrome.css`](.config/firefox/chrome/userChrome.css) gives the default theme Harbor Night colors and hides the top bar and the vertical tabs until hovered, with the tabs shown as Firefox's collapsed, icon-only sidebar. `⌃U` pins both. CSS can't respond to keys, so the switch is Firefox's own Open Tabs panel, which the CSS never draws. [`user.js`](.config/firefox/user.js) enables this and holds my hand-picked preferences (not a copy of `prefs.js`). Firefox reapplies it at every start, so a setting changed in the UI reverts unless `user.js` changes too. Both files are symlinked into the profile; the commands are at the top of `user.js`.

**Extensions and bookmarklets** ([`browser/`](browser)): Surfingkeys config, extension lists, and bookmarklets. Each bookmarklet `.js` file is the one-line `javascript:` URL to paste into a bookmark (`pbcopy < browser/invert-colors.js`). `invert-colors.js` inverts the page but leaves images alone; `invert-colors-including-images.js` inverts everything.

### Agent control

Coding agents drive my real, signed-in browser from the shell, so they can read pages that need a login.

**Firefox (in use):** [`firefox-cli`](https://github.com/respawn-llc/firefox-cli) (global npm package) plus a Firefox extension that pairs with it. Its agent skill is installed for Claude Code with [`skills`](https://skills.sh):

```sh
npx skills@latest add respawn-llc/firefox-cli -g -a claude-code -s firefox-cli -y
```

`firefox-cli doctor` checks the extension connection. Approving the pairing gives anything that can run `firefox-cli` full control of the Firefox session, including cookies and signed-in sites.

**Chromium alternative (documented, not installed):** Google's [Chrome DevTools CLI](https://developer.chrome.com/docs/devtools/agents/cli) (`chrome-devtools`, from the `chrome-devtools-mcp` npm package, Apache-2.0) sends commands to a background daemon that drives Chrome over the DevTools Protocol. By default it launches its own headless Chrome with a temporary profile; to use the signed-in profile, it attaches to the running Chrome (144+):

```sh
npm i -g chrome-devtools-mcp@latest
# enable chrome://inspect/#remote-debugging, then approve Chrome's prompt
chrome-devtools start --autoConnect
chrome-devtools list_pages
chrome-devtools take_snapshot 1
# Claude Code skill (re-copy after each update)
cp -R "$(npm root -g)/chrome-devtools-mcp/skills/chrome-devtools-cli" ~/.claude/skills/
```

Compared with `firefox-cli`, it adds DevTools features (console, network, performance traces, Lighthouse) and needs no extension. Usage statistics are on by default (`--usageStatistics=false` or `CHROME_DEVTOOLS_MCP_NO_USAGE_STATISTICS=1` turns them off).

## Dependency tracking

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
