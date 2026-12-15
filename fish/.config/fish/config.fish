if status is-interactive
    # Commands to run in interactive sessions can go here
    alias restow='stow -R -d ~/src/dotfiles/ -t ~/ . --adopt'
    alias ls='lsd -lh'
    alias la='lsd -lha'
    alias ld='lsd -ltrha'
    alias l='lsd'
    alias vi='nvim'

    # better program alternatives
    alias cat='batcat'
    alias bat='batcat'
    alias man='info'

    # GIT Aliases
    alias gs='git status'
    alias gb='git branch'
    alias gco='git checkout'
    alias gd='git diff'
    alias gcm='git commit -m'
    alias gp='git push'
    alias pull='git stash && git checkout main && git fetch origin && git pull origin main && git stash list'
    alias soft-reset='git reset --soft $(git merge-base main HEAD)'

    alias python='python3'
end

set -gx WGPU_BACKEND gl

# Hermes Agent command
fish_add_path "$HOME/.local/bin"

# Ruby gem executables
fish_add_path "$HOME/.local/share/gem/ruby/3.3.0/bin"

# Qwen Code PATH block begin
set -gx PATH '/home/madrax/src/dotfiles/fonts/.local/bin' $PATH
# Qwen Code PATH block end

# opencode
fish_add_path /home/madrax/.opencode/bin
