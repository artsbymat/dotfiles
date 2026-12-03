source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
    # do nothing
end

# Yazi file manager
function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	command rm -f -- "$tmp"
end

# Pastebin
function pastecmd
    curl -sS -F 'format=url' -F 'content=<-' https://dpaste.org/api/
end

function pasteclip
    wl-paste -n | pastecmd
end

function pastefile
    if test -n "$argv[1]"
        curl -sS -T "$argv[1]" https://qurl.sh
    else
        curl -sS -T - https://qurl.sh/stdin.txt
    end
end

alias v 'nvim'
alias vi 'nvim'
alias vim 'nvim'
alias rm 'trash'
alias ls 'eza --group-directories-first'
alias tree 'eza --tree'
alias cat 'bat --style=plain --paging=never'
alias p 'ping 8.8.8.8'
alias upgradeall='paru -Syu --sudoloop'

alias dotfiles '/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# alias 5173='ngrok http 5173'
# alias 4321='ngrok http 4321'
# alias 4173='ngrok http 4173'
# alias 3000='ngrok http 3000'

set -Ux EDITOR nvim
set -Ux VISUAL nvim
set -Ux SUDO_EDITOR nvim

set -Ux MANPAGER "nvim +Man!"
set -Ux SUDO_PROMPT "Only %p know the password  : "
set -Ux BROWSER "brave-origin"

set -Ux SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/ssh-agent.socket"
set -Ux SSH_ASKPASS "/usr/bin/ksshaskpass"
set -Ux SSH_ASKPASS_REQUIRE "force"

direnv hook fish | source
starship init fish | source

# PATH
fish_add_path ~/.bin
fish_add_path ~/.local/bin
fish_add_path ~/.cargo/bin
