# Dotfiles — Manjaro + i3wm

Configurações pessoais de ambiente Linux (**Manjaro Linux + i3wm**).

## Stack

- **Window Manager:** `i3` (gaps, multi-monitor hotplug/toggle, scratchpad para Thunderbird via `Win+t`, seletor de wallpaper com Rofi + `feh` via `Win+Shift+b`)
- **Compositor:** `picom` (sombras, cantos arredondados e blur `dual_kawase`)
- **Launcher:** `rofi` (tema em grade 4×4 + menu de favoritos)
- **Terminal:** `Terminator` (translúcido com fonte `MesloLGS NF`) + `tmux`
- **Editor:** `Neovim` com **LazyVim** (`tokyonight` transparente)
- **Temas / Arquivos:** `Matcha-dark-azul`, `Papirus-Dark-Maia`, `Thunar`, `qt5ct`

## Estrutura

- `home/` — `.bashrc`, `.profile`, `.bash_profile`, `.tmux.conf`
- `config/` — `i3`, `picom`, `rofi`, `terminator`, `nvim`, `gtk-3.0`, `qt5ct`, `xfce4`, `Thunar`, `mimeapps.list`
- `local/bin/` — scripts utilitários (`i3-wallpaper`, `i3-thunderbird`, `bateria`, `okular-safe`, `pdf-scan`, `pdf-scan-dir`)
- `local/share/applications/` — atalhos `.desktop` personalizados
- `pacotes-*.txt` — inventário de pacotes (`pacman`, AUR e Flatpak)
