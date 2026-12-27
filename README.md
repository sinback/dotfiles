# dotfiles

sinback's dotfiles for fbash (Arch Linux / Hyprland).

## Structure

| Directory | Purpose | Stow command |
|-----------|---------|--------------|
| `config/` | App configs mirroring `~/.config/` | `stow config` |
| `bin/` | User scripts mirroring `~/.local/bin/` | `stow bin` |
| `home/` | Dotfiles that live directly in `$HOME` (e.g. `.XCompose`) | `stow home` |
| `shells/` | Shell configs (migration in progress) | `stow shells` |
| `vim/` | Vim/Neovim config (migration in progress) | `stow vim` |
| `ssh/` | SSH configuration mirroring `~/.ssh`| `stow ssh` |

## Setup

Requires [GNU Stow](https://www.gnu.org/software/stow/). From the repo root:

```bash
stow config
stow bin
stow home
stow shells
stow vim
stow ssh
```

Make sure `~/.local/bin` is on your `$PATH`.

## System config

Some settings live outside the stow structure and must be applied manually:

- **`/etc/polkit-1/rules.d/50-fprintd.rules`** — allows wheel group to enroll fingerprints without a password prompt. See `fingerprint_setup.md`.
- **`/etc/sudoers.d/micmute`** — allows wheel group to write to the ThinkPad mic mute LED without a password prompt:
  ```
  %wheel ALL=(root) NOPASSWD: /usr/bin/tee /sys/class/leds/platform\:\:micmute/brightness
  ```

## Firefox

`firefox/user.js` contains `about:config` overrides. It is not stow-managed — deploy manually:

```bash
cp firefox/user.js ~/.mozilla/firefox/$(grep -m1 'Path=' ~/.mozilla/firefox/profiles.ini | cut -d= -f2)/user.js
```

## Packages

See `PACKAGES.txt` for pacman/paru dependencies.
