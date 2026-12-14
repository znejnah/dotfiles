# dotfiles

My personal configuration files for **Arch Linux** (and shared cross-platform configs with **macOS**), managed with **GNU Stow**.

Designed for keyboard-driven development, minimal dependencies, and wallpaper-agnostic visual consistency on an AMD Zen 4 + NVIDIA RTX 50 series workstation (with Windows 11 in dual-boot for gaming).

---

## Visual Identity: Minimalist (Monochrome Carbon)

An opaque monochrome carbon foundation paired with muted semantic accents so UI legibility stays completely independent of the active wallpaper.

| Role                        | Name            | Hex Code  |
| :-------------------------- | :-------------- | :-------- |
| **Base Backdrop**           | Carbon Black    | `#121212` |
| **Elevated Surfaces**       | Elevated Carbon | `#1f1f1f` |
| **Borders & Dividers**      | Subtle Border   | `#262626` |
| **Structural Lines**        | Neutral Slate   | `#525252` |
| **Secondary / Muted Text**  | Muted Gray      | `#8e8e8e` |
| **Primary Text**            | Crisp Off-White | `#e5e5e5` |
| **Highlighted Focus**       | Bright White    | `#f5f5f5` |
| **Success / Staged / Exec** | Muted Sage      | `#88ab92` |
| **Warning / Duration**      | Muted Sand      | `#c7ab7a` |
| **Info / Night / Media**    | Muted Slate     | `#879cb8` |
| **Dawn Cycle**              | Muted Teal      | `#7fa8ad` |
| **Critical / Errors**       | Muted Rose      | `#c97a7e` |

---

## Core Architecture

Rather than hardcoding every installed package here, the full native and AUR software inventory is automatically tracked in `packages/` via a `pacman` post-transaction hook.

| Layer                | Stack                                                                                                                                                                                                                      |
| :------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **OS & Hardware**    | Arch Linux (Pure 64-bit) & macOS · AMD Ryzen 5 7500F, NVIDIA GeForce RTX 5070, 32 GB RAM                                                                                                                                   |
| **Desktop & Bar**    | [Hyprland](https://hyprland.org/) (Lua config), [Waybar](https://github.com/Alexays/Waybar), [Fuzzel](https://codeberg.org/dnkl/fuzzel), [Dunst](https://dunst-project.org/)                                               |
| **Session & Idle**   | [hyprpaper](https://wiki.hypr.land/Hypr-Ecosystem/hyprpaper/), [hyprlock](https://wiki.hypr.land/Hypr-Ecosystem/hyprlock/), [hypridle](https://wiki.hypr.land/Hypr-Ecosystem/hypridle/)                                    |
| **Terminal & Shell** | [Kitty](https://sw.kovidgoyal.net/kitty/), Zsh / Bash, [Starship](https://starship.rs/), `fzf`, `zoxide`                                                                                                                   |
| **Editor & Dev**     | [Zed](https://zed.dev/), [Hurl](https://hurl.dev/), `websocat`, `grpcurl`, `oha`                                                                                                                                           |
| **Files & Media**    | [Yazi](https://yazi-rs.github.io/), [imv](https://sr.ht/~exec64/imv/), [Zathura](https://pwmt.org/projects/zathura/), `grim` + `slurp` + [Satty](https://github.com/gabm/Satty), `cliphist`                                |
| **System TUIs**      | [bottom](https://github.com/ClementTsang/bottom), [Fastfetch](https://github.com/fastfetch-cli/fastfetch), [wiremix](https://github.com/tsowell/wiremix) (PipeWire), [bluetui](https://github.com/pythops/bluetui) (BlueZ) |

---

## Highlights & Workflows

- **Cross-Platform Shell:** Unified `zsh`, `bash`, `aliases`, and `starship` configs working seamlessly across Arch Linux and macOS (automatic plugin discovery, resize-safe left-aligned prompt, `fzf`-powered `ahelp()` browser, and `archup` / `mirrors` maintenance helpers).
- **Minimalist Waybar:** Opaque floating Carbon Black islands with fixed-size centered workspace circles (`●` active, `○` occupied, `•` empty), a dynamic solar-cycle clock (`custom/clock`) with calendar tooltip, and lightweight network/CPU/RAM/audio/Bluetooth controls.
- **Wallpaper-Agnostic Setup:** Local wallpapers stay untracked in Git. Pressing `g w` inside **Yazi** runs `setbg` to update the active wallpaper symlink and reload `hyprpaper` on the fly, while `hyprlock` dynamically blurs a live screenshot.
- **Keyboard-First Utilities:** Icon-free `fuzzel` launcher & clipboard history (`cliphist`), `satty` floating screenshot annotations, and floating Kitty TUI windows for audio (`wiremix`) and Bluetooth (`bluetui`).

---

## Quick Deployment

Each top-level folder is a standalone **GNU Stow** package matching its target path in `$HOME`.

```bash
git clone https://github.com/znejnah/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Deploy specific modules (example: cross-platform shell)
stow -Rt ~ aliases starship zsh

# Or deploy your full Arch Linux stack
stow -Rt ~ <modules...>
```

### Package Sync (Arch Linux)

Native and AUR package lists are automatically exported to `packages/arch-native.txt` and `packages/arch-aur.txt` on every `pacman`/`yay` transaction.

```bash
sudo pacman -S --needed - < ~/dotfiles/packages/arch-native.txt
yay -S --needed - < ~/dotfiles/packages/arch-aur.txt
```

---

## Documentation

- `docs/arch_installation_roadmap.md` — Pure 64-bit Arch Linux + Hyprland installation and bootstrap guide.
- `docs/hyprland_cheat_sheet.md` — Keybindings and daily workflow reference.
