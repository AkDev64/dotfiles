export EDITOR=/usr/bin/nano
export QT_QPA_PLATFORMTHEME="qt5ct"
export QT_AUTO_SCREEN_SCALE_FACTOR=0
export GTK2_RC_FILES="$HOME/.gtkrc-2.0"
. "$HOME/.cargo/env"

# >>> coursier install directory >>>
export PATH="$PATH:/home/adriano/.local/share/coursier/bin"
# <<< coursier install directory <<<


# Added by Antigravity CLI installer
export PATH="/home/adriano/.local/bin:$PATH"

# Octop
export PATH="/home/adriano/.octop/bin:$PATH"
