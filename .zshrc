# added by compinstall
zstyle :compinstall filename "$HOME/.zshrc"
autoload -Uz compinit

# pure zsh
fpath=( "$HOME/.zsh/pure" $fpath )
autoload -U promptinit; promptinit
prompt pure
compinit

# colors
eval "$(dircolors)"
alias ls="ls --color=auto"
alias ll="ls --color=auto -lshaF"
alias grep="grep --color=auto"

# activate the shared python venv (~/.venv) on demand; not auto-sourced
alias venv='source ~/.venv/bin/activate'

# git and GitHub shorthands
alias ftch='git fetch --all --prune'
alias pull='git pull --ff-only'
alias push='git push'
alias clne='gh repo clone'
alias ghpr='gh pr create'
alias gadd='git add -A'
alias gcmt='git commit -m'

# zoxide: frecency dir-jump, the maintained successor to the abandoned fasd. `--cmd j`
# preserves the old `j` habit — `j <q>` cd's to the top-ranked match, `ji <q>` opens an
# fzf picker (needs the fzf binary). Directories only: fasd's file commands (f/a/s/sf/sd)
# are gone — use fzf's Ctrl-T (files) / Ctrl-R (history) / Alt-C (cd) instead.
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh --cmd j)"
fi

# keychain starts an ssh-agent on first login and reuses $SSH_AUTH_SOCK
# across subsequent shells so every terminal shares one unlocked key. Our
# id_ed25519 is passphrase-less (see README SSH-Keys), so the passphrase-
# cache role is moot — keychain still pulls its weight as agent supervision
# and per-user socket plumbing, which is why the line stays.
if command -v keychain >/dev/null 2>&1; then
  eval "$(keychain --eval --quiet id_ed25519)"
elif [ -z "${_KEYCHAIN_WARNED:-}" ]; then
  echo "keychain not found; SSH keys not loaded"
  export _KEYCHAIN_WARNED=1
fi

# bindkey
bindkey -e
bindkey "^?" backward-delete-char
bindkey "^[[1;5C" emacs-forward-word
bindkey "^[[1;5D" emacs-backward-word
bindkey "^[[2~" overwrite-mode
bindkey "^[[3~" delete-char
bindkey "^[[5C" end-of-line
bindkey "^[[5D" beginning-of-line
bindkey "^[[F" end-of-line
bindkey "^[[H" beginning-of-line
bindkey "^[^[[C" forward-word
bindkey "^[^[[D" backward-word

# history
setopt APPEND_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY
setopt SHARE_HISTORY
HISTFILE="$HOME/.histfile"
HISTSIZE=100000
SAVEHIST=1000000
# SHARE_HISTORY alone only picks up new entries when a shell reads history
# at its next command. With many concurrent terminals, that means a command
# run in terminal A won't show up in terminal B's up-arrow until B runs its
# own next command — too late if you want to `!!` a sibling shell's line.
# The precmd hook flushes this shell's new entries (fc -AI) and re-reads
# the shared file (fc -R) on every prompt, so all open shells converge.
autoload -Uz add-zsh-hook
_shared_history_sync() {
  fc -AI
  fc -R
}
add-zsh-hook precmd _shared_history_sync

# environment
export CLICOLOR=true
export EDITOR=vim
export GOPATH="$HOME/.go"
export GOMODCACHE="$GOPATH/pkg/mod"
export GOCACHE="$HOME/.go/cache"
export LSCOLORS="exfxcxdxbxegedabagacad"
export PATH="$PATH:$HOME/.bin"
export PATH="$PATH:$HOME/.cargo/bin"
export PATH="$PATH:$GOPATH/bin"
if command -v ruby >/dev/null 2>&1; then
  export GEM_HOME="$(ruby -e 'puts Gem.user_dir')"
  gem_bindir="$(ruby -e 'print Gem.user_dir')/bin"
  case ":$PATH:" in
    *":$gem_bindir:"*) ;;
    *) export PATH="$PATH:$gem_bindir" ;;
  esac
  unset gem_bindir
fi
export BUNDLE_PATH="$HOME/.local/share/gem"
export SHELL="/usr/bin/zsh"
# GPG_TTY lets gpg-agent fall back to pinentry-curses on this terminal when
# no GUI pinentry is reachable (e.g., SSH sessions, or pinentry-gtk failing
# with "Inappropriate ioctl for device" because the agent was started by
# systemd without DISPLAY). Guarded by `tty` so non-interactive shells and
# piped invocations don't export a bogus "not a tty" value.
if gpg_tty=$(tty 2>/dev/null); then
  export GPG_TTY="$gpg_tty"
fi
export TERMINAL="/usr/bin/terminator"
export MAKEFLAGS="-j $(nproc)"

# fish-like
if [[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# auto-suggestions
if [[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# fzf :)
setopt AUTO_CD
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Welcome the user
echo "Welcome back, $USER! <3"

# NVM
# `lts/krypton` is a moving codename — verify against `nvm list` before
# "upgrading" it (see memory: feedback_nvm_lts_krypton.md). This line runs
# unconditionally on every shell start, which is why CI defers sourcing
# .zshrc until after the Extras step installs nvm (see CLAUDE.md — the
# README ↔ ci.yml coupling documents this specific divergence).
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
nvm use --silent lts/lithium

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"

# Android / Flutter
export ANDROID_HOME="$HOME/.android-sdk"
export ANDROID_SDK_ROOT="$HOME/.android-sdk"
export ANDROID_USER_HOME="$HOME/.android"   # optional but recommended
export PATH="$ANDROID_HOME/tools/bin:$ANDROID_HOME/platform-tools:$PATH"
export FVM_CACHE_PATH="$HOME/.fvm"
export PATH="$FVM_CACHE_PATH/versions/stable/bin:$PATH"
[[ -f "$HOME/.dart-cli-completion/zsh-config.zsh" ]] && . "$HOME/.dart-cli-completion/zsh-config.zsh" || true
