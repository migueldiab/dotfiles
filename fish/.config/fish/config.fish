# 1. Pre-cache uname so Fish never spawns /usr/bin/uname
set -g __fish_uname Darwin

# 2. Override fish_vcs_prompt to do nothing automatically
function fish_vcs_prompt
end

# 3. Create an on-demand command to check git branch/status when you want it
function git_info --description 'Show git prompt info on demand'
    fish_git_prompt " (%s)"
    echo
end


if status is-interactive
    # Commands to run in interactive sessions can go here
    alias restow='stow -R -d ~/src/dotfiles/ -t ~/ . --adopt'
    alias ls='lsd -lh'
    alias la='lsd -lha'
    alias ld='lsd -ltrha'
    alias l='lsd'
    alias vi='nvim'

    # better program alternatives
    alias cat='bat'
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

    alias cdb='cd /mnt/book'
    alias cdd='cd ~/src/dotfiles'
    alias cdp='cd ~/src/personal-event-notifier'
    alias cds='cd ~/src/sysconfig'
    alias cdsrv='cd /srv'
    alias cdw='cd /mnt/wedes'
end

set -gx WGPU_BACKEND gl
if test (uname) != Darwin
    # Hermes Agent command
    # Qwen Code PATH block begin
    fish_add_path "$HOME/.local/bin"

    # Ruby gem executables
    fish_add_path "$HOME/.local/share/gem/ruby/3.3.0/bin"

    # opencode
    fish_add_path $HOME/.opencode/bin
end

source ~/.env
