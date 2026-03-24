# CLAUDE.md

## Project
sinback's dotfiles for fbash (Arch Linux / Hyprland).

## Structure
- `.config/` — app configs (ghostty, hypr, kitty, gtk, qt, xfce4, etc.)
- `shells/` — shell configs (bashrc, profile, zshrc, aliases — migration in progress)
- `vim/` — vim/neovim config (migration in progress)
- `PACKAGES.txt` — pacman/paru package list

## Conventions
- Config files go in `.config/<app>/` mirroring `~/.config/<app>/`
- Shell configs go in `shells/`
- Keep PACKAGES.txt updated when adding/removing system dependencies
- Update README.md after confirming a new system config or feature is working

## Open Work
See `shells/TODO.txt` and `vim/TODO.txt` for in-progress migration tasks.
