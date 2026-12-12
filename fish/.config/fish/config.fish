set -g fish_greeting ""
starship init fish | source
alias reload="source ~/.config/fish/config.fish"
alias ls='eza --icons'

# Add local bin to path if not already there
if not contains ~/.local/bin $PATH
    set -p PATH ~/.local/bin
end

# Run nitch on startup
if status is-interactive
    nitch
end

#For Yazi

function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	command rm -f -- "$tmp"
end

export EDITOR="helix"


# Automatically activate local Python virtual environment (.venv) when entering a directory
function __auto_source_venv --on-variable PWD
    if test -d .venv
        if test -z "$VIRTUAL_ENV"
            source .venv/bin/activate.fish
        end
    else
        if test -n "$VIRTUAL_ENV"
            deactivate
        end
    end
end





if not set -q SSH_AUTH_SOCK
    eval (ssh-agent -c) > /dev/null
    ssh-add ~/.ssh/id_ed25519 > /dev/null 2>&1
end
