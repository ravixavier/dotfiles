# ~/.zshrc
eval "$(starship init zsh)"

# Zoxide
eval "$(zoxide init zsh)"

# History
HISTFILE=~/.shell_zsh_history
HISTSIZE=20000
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt APPEND_HISTORY HIST_IGNORE_SPACE HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS HIST_IGNORE_DUPS HIST_VERIFY
setopt SHARE_HISTORY EXTENDED_HISTORY

# Shell options
# setopt PROMPT_SUBST AUTO_CD CORRECT NO_BEEP GLOB_DOTS
# precmd() { print -n "\033]0;${PWD}\007" }

# FZF
source <(fzf --zsh)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CMD_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS="
  --style full
  --height ~80%
  --min-height=10
  --layout=reverse
  --border-label=' fzf '
  --border-label-pos=3
  --prompt='  '
  --pointer='➜'
  --marker='✓'
  --scrollbar='│'
"
export FZF_CTRL_T_OPTS="
--preview 'bat --style=numbers,changes --color=always --line-range=:80 {}'
--bind 'ctrl-/:toggle-preview'
"
export FZF_ALT_C_OPTS="
  --preview 'eza --tree --color=always --icons --level=2 {}'
  --bind 'ctrl-/:toggle-preview'
"

# Keybindings
bindkey -v
bindkey -M viins 'kj' vi-cmd-mode
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line
bindkey -M viins '^K' kill-line
bindkey -M viins '^U' backward-kill-line
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^H' backward-delete-char
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^R' history-incremental-search-backward
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# Aliases — eza
alias l='eza --long --tree --level=1 --all --icons --group-directories-last --git-repos --git --no-permissions --no-filesize --no-user --no-time'
alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --group-directories-first --git'
alias la='eza -lha --icons --group-directories-first --git'
alias lt='eza --tree --icons --level=2'
alias lt3='eza --tree --icons --level=3'

# Aliases — bat
export BAT_THEME="base16"
alias cat='bat --paging=never'
alias less='bat --paging=always'

# Aliases — geral
alias ~='cd ~'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias mkdir='mkdir -p'
alias nvi='nvim $(fzf --style full -m --preview="bat --color=always {}")'
alias lg='lazygit'
alias lzd='lazydocker'
alias cd='z'
alias cdi='zi'
alias minikctl="minikube kubectl"
# Alias recomendado no .zshrc
alias brew-up='brew update && brew upgrade'


# Logi Build Haptics
source ~/.config/logi-build-haptics/integration.zsh
