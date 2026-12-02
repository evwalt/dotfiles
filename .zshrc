# ~/.zshrc
# Standalone config, no framework. Sections marked "from omz" were ported
# from Oh My Zsh's lib/*.zsh and the agnoster theme, then trimmed.
# Aliases live in ~/.aliases; PATH lives in ~/.zprofile.

typeset -U path PATH   # dedupe

# --- .zprofile guard: non-login interactive shells (e.g. tmux panes) still get PATH ---
if [ -z "$ZPROFILE_LOADED" ] && [ -f "$HOME/.zprofile" ]; then
  source "$HOME/.zprofile"
fi

# --- History (from omz lib/history.zsh) ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history hist_expire_dups_first hist_ignore_dups \
       hist_ignore_space hist_verify share_history

# --- Directory navigation (from omz lib/directories.zsh) ---
setopt auto_cd auto_pushd pushd_ignore_dups pushdminus

alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias -- -='cd -'
alias 1='cd -1' 2='cd -2' 3='cd -3' 4='cd -4' 5='cd -5'
alias 6='cd -6' 7='cd -7' 8='cd -8' 9='cd -9'

alias md='mkdir -p'
alias rd=rmdir

d() {
  if [[ -n $1 ]]; then
    dirs "$@"
  else
    dirs -v | head -n 10
  fi
}

alias lsa='ls -lah'
alias ll='ls -lh'
alias la='ls -lAh'
# `l` is defined in ~/.aliases.

# ls colors (from omz lib/theme-and-appearance.zsh): bold teal/cyan dirs,
# default (white) regular files, on BSD ls.
export CLICOLOR=1
export LSCOLORS="Gxfxcxdxbxegedabagacad"

# --- Misc shell options (from omz lib/misc.zsh) ---
setopt multios long_list_jobs interactivecomments
(( $+commands[less] )) && { export PAGER=less; export LESS='-R'; }
alias _='sudo '
if (( $+commands[ack-grep] )); then
  alias afind='ack-grep -il'
elif (( $+commands[ack] )); then
  alias afind='ack -il'
fi

# --- Completion system (from omz lib/completion.zsh + oh-my-zsh.sh compinit) ---
zmodload -i zsh/complist
WORDCHARS=''
unsetopt menu_complete flowcontrol
setopt auto_menu complete_in_word always_to_end

autoload -Uz compinit
# Full security audit + rebuild once/day; instant load (-C) the rest of the time.
_zcompdump="${ZDOTDIR:-$HOME}/.zcompdump"
if [[ -n ${_zcompdump}(#qN.mh+24) ]]; then
  compinit -C -d "$_zcompdump"
else
  compinit -d "$_zcompdump"
fi
unset _zcompdump

bindkey -M menuselect '^o' accept-and-infer-next-history
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' list-colors ''
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'
zstyle ':completion:*:*:*:*:processes' command "ps -u $USER -o pid,user,comm -w -w"
zstyle ':completion:*:cd:*' tag-order local-directories directory-stack path-directories
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "${ZDOTDIR:-$HOME}/.zcompcache"

autoload -Uz bashcompinit && bashcompinit

# --- Key bindings: vi mode, plus omz lib/key-bindings.zsh extras ---
# Cursor is a beam in insert mode and a block in normal mode and while
# commands run, so programs like nvim start with a block.
_cursor_beam()  { print -n '\e[6 q' }
_cursor_block() { print -n '\e[2 q' }
zle-keymap-select() { [[ $KEYMAP == vicmd ]] && _cursor_block || _cursor_beam }
zle -N zle-keymap-select

if (( ${+terminfo[smkx]} )) && (( ${+terminfo[rmkx]} )); then
  zle-line-init() { echoti smkx; _cursor_beam }
  zle-line-finish() { echoti rmkx; _cursor_block }
else
  zle-line-init() { _cursor_beam }
  zle-line-finish() { _cursor_block }
fi
zle -N zle-line-init
zle -N zle-line-finish

bindkey -v
KEYTIMEOUT=1   # 10ms Esc delay instead of 400ms

# Share the vi register with the macOS clipboard, like nvim's unnamedplus:
# yanks, deletes, and changes copy to it; p/P paste from it.
_vi_clip_copy() { zle .$WIDGET; print -rn -- "$CUTBUFFER" | pbcopy }
for w in vi-yank vi-yank-whole-line vi-yank-eol vi-delete vi-delete-char \
         vi-backward-delete-char vi-kill-eol vi-change vi-change-eol vi-change-whole-line; do
  zle -N $w _vi_clip_copy
done
_vi_clip_paste() { CUTBUFFER=$(pbpaste); zle .$WIDGET }
zle -N vi-put-after _vi_clip_paste
zle -N vi-put-before _vi_clip_paste

# Back to emacs mode: swap `bindkey -v` for `bindkey -e`, delete the cursor
# hooks above (keep the smkx/rmkx pair), and uncomment this for a steady block:
# echo -ne "\e[2 q"
# trap 'echo -ne "\e[2 q"' EXIT

# Keep common emacs keys in insert mode.
bindkey '^a' beginning-of-line
bindkey '^e' end-of-line
bindkey '^k' kill-line
bindkey '^w' backward-kill-word
bindkey '^u' backward-kill-line
bindkey '^h' backward-delete-char

[[ -n "${terminfo[kpp]}" ]] && bindkey "${terminfo[kpp]}" up-line-or-history
[[ -n "${terminfo[knp]}" ]] && bindkey "${terminfo[knp]}" down-line-or-history

autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
[[ -n "${terminfo[kcuu1]}" ]] && bindkey "${terminfo[kcuu1]}" up-line-or-beginning-search
[[ -n "${terminfo[kcud1]}" ]] && bindkey "${terminfo[kcud1]}" down-line-or-beginning-search

[[ -n "${terminfo[khome]}" ]] && bindkey "${terminfo[khome]}" beginning-of-line
[[ -n "${terminfo[kend]}"  ]] && bindkey "${terminfo[kend]}"  end-of-line
[[ -n "${terminfo[kcbt]}"  ]] && bindkey "${terminfo[kcbt]}"  reverse-menu-complete

bindkey '^?' backward-delete-char
if [[ -n "${terminfo[kdch1]}" ]]; then
  bindkey "${terminfo[kdch1]}" delete-char
else
  bindkey '^[[3~' delete-char
  bindkey '^[3;5~' delete-char
fi

bindkey '^[[3;5~' kill-word        # Ctrl-Delete
bindkey '^[[1;5C' forward-word     # Ctrl-Right
bindkey '^[[1;5D' backward-word    # Ctrl-Left

bindkey '\ew' kill-region
bindkey -s '\el' '^q ls\n'
bindkey '^r' history-incremental-search-backward
bindkey ' ' magic-space

autoload -U edit-command-line
zle -N edit-command-line
bindkey '\C-x\C-e' edit-command-line
bindkey -M vicmd v edit-command-line
bindkey '^[m' copy-prev-shell-word

# --- Terminal title (from omz lib/termsupport.zsh) — cheap, tmux/iTerm aware ---
_title() {
  setopt localoptions nopromptsubst
  case "$TERM" in
    screen*|tmux*) print -Pn "\ek${1:q}\e\\" ;;
    xterm*|rxvt*|alacritty*|wezterm*)
      print -Pn "\e]2;${2:q}\a\e]1;${1:q}\a" ;;
  esac
}
_omz_like_precmd() { _title "%15<..<%~%<<" "%n@%m:%~" }
autoload -Uz add-zsh-hook
add-zsh-hook precmd _omz_like_precmd

# --- Prompt: agnoster-derived segments in Harbor Night colors ---
setopt promptsubst
autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' get-revision true
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' stagedstr '+'
zstyle ':vcs_info:*' unstagedstr '±'
zstyle ':vcs_info:*' formats ' %u%c'
zstyle ':vcs_info:*' actionformats ' %u%c'

# Plain-text friendly: no Powerline glyphs, so copy/paste stays clean.
# Segments are separated by background color changes only.
DEFAULT_USER=evan   # user@host is shown only for other users or over SSH

_prompt_segment() {
  # Background arg is ignored: segments use the terminal background and are
  # distinguished by text color only, separated by a space.
  local fg
  [[ -n $2 ]] && fg="%F{$2}" || fg="%f"
  [[ $_CURRENT_BG != 'NONE' ]] && print -n " "
  print -n "%{%k$fg%}"
  _CURRENT_BG=$1
  [[ -n $3 ]] && print -n $3
}

_prompt_end() {
  print -n "%{%k%f%} "
  _CURRENT_BG=''
}

_prompt_status() {
  local -a symbols
  [[ $RETVAL -ne 0 ]] && symbols+="%{%F{red}%}×"
  [[ $UID -eq 0 ]] && symbols+="%{%F{yellow}%}#"
  [[ $(jobs -l | wc -l) -gt 0 ]] && symbols+="%{%F{cyan}%}&"
  [[ -n "$symbols" ]] && _prompt_segment black default "$symbols"
}

_prompt_virtualenv() {
  [[ -n "$CONDA_DEFAULT_ENV" ]] && _prompt_segment magenta magenta "🐍 $CONDA_DEFAULT_ENV"
  [[ -n "$VIRTUAL_ENV" ]] && _prompt_segment blue blue "(${VIRTUAL_ENV:t})"
}

_prompt_aws() {
  [[ -z "$AWS_PROFILE" ]] && return
  case "$AWS_PROFILE" in
    *-prod|*production*) _prompt_segment red red "AWS: $AWS_PROFILE" ;;
    *) _prompt_segment green green "AWS: $AWS_PROFILE" ;;
  esac
}

_prompt_context() {
  if [[ "$USERNAME" != "$DEFAULT_USER" || -n "$SSH_CLIENT" ]]; then
    _prompt_segment black default "%(!.%{%F{yellow}%}.)%n@%m"
  fi
}

_prompt_dir() {
  # Harbor Night: periwinkle text (Claude Code's accent) on the terminal background
  _prompt_segment '#252a48' '#b1b9f9' '%~'
}

_prompt_git() {
  (( $+commands[git] )) || return
  local ref dirty branch_char
  if [[ "$(command git rev-parse --is-inside-work-tree 2>/dev/null)" = "true" ]]; then
    dirty=$(command git status --porcelain --ignore-submodules 2>/dev/null)
    ref=$(command git symbolic-ref HEAD 2>/dev/null) || \
      ref="→ $(command git rev-parse --short HEAD 2>/dev/null)"

    # Darker slate block; dirty/clean shows in the text color
    if [[ -n $dirty ]]; then
      _prompt_segment '#181a2c' yellow
    else
      _prompt_segment '#181a2c' green
    fi

    local ahead behind
    ahead=$(command git log --oneline @{upstream}.. 2>/dev/null)
    behind=$(command git log --oneline ..@{upstream} 2>/dev/null)
    if [[ -n "$ahead" && -n "$behind" ]]; then
      branch_char=$'↕'
    elif [[ -n "$ahead" ]]; then
      branch_char=$'↑'
    elif [[ -n "$behind" ]]; then
      branch_char=$'↓'
    fi

    vcs_info
    print -n "${${ref/refs\/heads\//${branch_char:+$branch_char }}}${vcs_info_msg_0_%% }"
  fi
}

_prompt_yadm_segment() {
  local label=$1
  local branch=$2
  local dirty=$3

  if [[ -n "$dirty" ]]; then
    _prompt_segment '#181a2c' yellow
  else
    _prompt_segment '#181a2c' green
  fi

  print -n "$label $branch"
}

_prompt_yadm_private() {
  local branch dirty
  branch="$(yadm-private branch --show-current 2>/dev/null)" || return
  dirty="$(yadm-private status --porcelain --untracked-files=no 2>/dev/null)"
  _prompt_yadm_segment r "$branch" "$dirty"
}

_prompt_yadm_public() {
  local branch dirty
  branch="$(yadm-public branch --show-current 2>/dev/null)" || return
  dirty="$(yadm-public status --porcelain --untracked-files=no 2>/dev/null)"
  _prompt_yadm_segment u "$branch" "$dirty"
}

# Optional yadm segments (u = public, r = private); toggle with ypt/yptu/yptr.
YADM_PROMPT_PUBLIC=false
YADM_PROMPT_PRIVATE=false

yadm-prompt-toggle() {
  case "$1" in
    public)
      if [[ "$YADM_PROMPT_PUBLIC" == true ]]; then
        YADM_PROMPT_PUBLIC=false
      else
        YADM_PROMPT_PUBLIC=true
      fi
      ;;
    private)
      if [[ "$YADM_PROMPT_PRIVATE" == true ]]; then
        YADM_PROMPT_PRIVATE=false
      else
        YADM_PROMPT_PRIVATE=true
      fi
      ;;
    both|"")
      if [[ "$YADM_PROMPT_PUBLIC" == true || "$YADM_PROMPT_PRIVATE" == true ]]; then
        YADM_PROMPT_PUBLIC=false
        YADM_PROMPT_PRIVATE=false
      else
        YADM_PROMPT_PUBLIC=true
        YADM_PROMPT_PRIVATE=true
      fi
      ;;
    *)
      echo "usage: yadm-prompt-toggle [public|private|both]"
      return 1
      ;;
  esac

  zle reset-prompt 2>/dev/null || true
}

build_prompt() {
  RETVAL=$?
  _CURRENT_BG='NONE'
  _prompt_status
  _prompt_virtualenv
  _prompt_aws
  _prompt_context
  _prompt_dir
  _prompt_git
  [[ "$YADM_PROMPT_PRIVATE" == true ]] && _prompt_yadm_private
  [[ "$YADM_PROMPT_PUBLIC" == true ]] && _prompt_yadm_public
  _prompt_end
}

PROMPT='%{%f%b%k%}$(build_prompt)'

# --- yadm wrappers (aliases in ~/.aliases build on these) ---
yadm-public() {
  command yadm "$@"
}

yadm-private() {
  command yadm \
    --yadm-dir "$HOME/.config/yadm-private" \
    --yadm-data "$HOME/.local/share/yadm-private" \
    "$@"
}

[ -r ~/.aliases ] && source ~/.aliases
[ -r ~/dev/job-search/tool-job-search.zsh ] && source ~/dev/job-search/tool-job-search.zsh

# --- Private, machine-specific settings (tracked in the private yadm repo) ---
[ -r ~/.config/zsh/private.zsh ] && source ~/.config/zsh/private.zsh

# --- Node via nvm ---
export NVM_DIR="$HOME/.nvm"
# Default Node on PATH up front so non-interactive children (Claude Code hooks via /bin/sh, editors, scripts) find node and global bins.
# Resolved from nvm's default alias (major, e.g. "24") to the newest installed match, so installing/removing patch versions needs no edit here.
_nvm_major=$(<"$NVM_DIR/alias/default"); _nvm_bin=("$NVM_DIR"/versions/node/v${_nvm_major#v}.*(Nn[-1]))
(( $#_nvm_bin )) && export PATH="$_nvm_bin/bin:$PATH"
unset _nvm_major _nvm_bin
# Wrappers that must shadow nvm global bins (firefox-cli tab marker).
export PATH="$HOME/.local/shims:$PATH"
nvm()  { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; nvm "$@"; }
node() { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; node "$@"; }
npm()  { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; npm "$@"; }
npx()  { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; npx "$@"; }
markdownlint-cli2() { unset -f nvm node npm npx markdownlint-cli2 2>/dev/null; . "$NVM_DIR/nvm.sh"; markdownlint-cli2 "$@"; }

# --- ghcup (Haskell) ---
[ -f "${HOME}/.ghcup/env" ] && source "${HOME}/.ghcup/env"
