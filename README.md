# Dotfiles — EndeavourOS + KDE Plasma (`endeavouros-kde`)

Configuración actual del entorno de escritorio sobre **EndeavourOS** con **KDE Plasma**, **Zsh (Oh My Zsh)**, **Neovim (LazyVim)**, **Fastfetch** y **btop**.

> La configuración anterior de Arch Linux (`bspwm` + `polybar` + `rofi`) se conserva intacta en la rama `main`.

## Contenido
- `zsh/.zshrc` — Configuración de Oh My Zsh (`candy`, `fzf`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `zsh-completions`, `history-substring-search`)
- `git/.gitconfig` — Configuración base de Git + credential helper `gh`
- `config/nvim/` — Configuración de Neovim basada en LazyVim (`lazy-lock.json`, `lua/`)
- `config/fastfetch/` — Layout personalizado de Fastfetch (`config.jsonc`)
- `config/btop/` — Configuración de `btop` (`btop.conf`)

## Instalación rápida
```bash
cp zsh/.zshrc ~/.zshrc
cp git/.gitconfig ~/.gitconfig
rsync -av config/nvim/ ~/.config/nvim/
rsync -av config/btop/ ~/.config/btop/
rsync -av config/fastfetch/ ~/.config/fastfetch/
```
