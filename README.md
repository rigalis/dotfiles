# Dotfiles — Arch Linux (HyDE / Hyprland)

Personal config collection for my Arch Linux desktop. For reference /
showcase only — not guaranteed portable out of the box.

## What's included

| Area | Path in repo |
|---|---|
| Shell | `home/.zshrc`, `.bashrc`, `.profile`, `home/.config/zsh/` |
| Window manager | `home/.config/hypr/` (Hyprland, hyprlock, idle, shaders, themes) |
| Bar / launcher / terminal | `.config/waybar/`, `.config/rofi/`, `.config/kitty/` |
| Editor & prompt | `.config/nvim/`, `.config/starship/`, `.config/fastfetch/` |
| Misc | `.config/btop/`, `.config/htop/`, `.config/gtk-3.0/` |
| HyDE runtime | `home/.local/share/hyde/` (scripts/themes Hyprland expects) |
| Packages | `packages/pacman.txt` (`pacman -Qq` snapshot, names only) |
| Templates | `home/.gitconfig.example`, `hypr/monitors.conf.example` |

## Install

```bash
git clone https://github.com/<your-username>/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh --dry-run   # preview, changes nothing
./install.sh             # backs up overwritten files, then copies
```

`install.sh` copies `home/` over `$HOME`. Existing files are first moved
to `~/.dotfiles-backup/<timestamp>/`. Re-run any time.

Then, manually:

1. **Display:** copy `~/.config/hypr/monitors.conf.example` → `monitors.conf`
   and set your outputs/resolution/scale.
2. **Git identity:** copy `~/.gitconfig.example` → `~/.gitconfig`, set name/email.
   `chmod 600`, fill in your own keys locally.
3. **Packages / HyDE:** this repo assumes a HyDE-based Hyprland setup
   (see [HyDE](https://github.com/prasanthrangan/hyprdots)). Install packages
   from `packages/pacman.txt` as needed; AUR/HyDE helpers are not vendored.
4. Restart your session / re-login for Hyprland + Waybar changes.

## Notes on portability

- Absolute `/home/<user>` paths were replaced with `$HOME` — some apps
  (e.g. Waybar includes) may still need path tweaks.
- Wallpapers/binaries, caches, `.bak` files and history files are excluded.
- Machine-specific values (monitor names, GPU/audio device names) may need editing.

## Updating this repo (bare-repo style, optional)

This export uses a normal git repo + `install.sh` for safety/auditability.
If you prefer the classic bare-repo workflow (`git --git-dir=$HOME/.dotfiles
--work-tree=$HOME checkout`), add files *explicitly by allowlist* only —
never `git add .` from `$HOME`.

## License

Personal reference only. Reuse at your own risk.
