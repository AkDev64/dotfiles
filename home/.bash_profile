#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc
. "$HOME/.cargo/env"

# >>> coursier install directory >>>
export PATH="$PATH:/home/adriano/.local/share/coursier/bin"
# <<< coursier install directory <<<


# Added by Antigravity CLI installer
export PATH="/home/adriano/.local/bin:$PATH"

# Octop
export PATH="/home/adriano/.octop/bin:$PATH"
