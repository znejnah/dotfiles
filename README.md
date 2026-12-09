# dotfiles

My personal configuration files for **Arch Linux** (and shared cross-platform configs with **macOS**), managed with **GNU Stow**.

Designed for keyboard-driven development, minimal dependencies, wallpaper-agnostic consistency, and high refresh-rate gaming on an AMD Zen 4 + NVIDIA RTX 50 series setup.

---

## System Specs & Stack

| Component            | Tool / Hardware                                                                                                                                                                           |
| :------------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **OS**               | Arch Linux (Dual-boot with Windows) & macOS                                                                                                                                               |
| **WM / Compositor**  | [Hyprland](https://hyprland.org/) (configured in Lua)                                                                                                                                     |
| **Terminal**         | [Kitty](https://sw.kovidgoyal.net/kitty/)                                                                                                                                                 |
| **Shell**            | [Zsh](https://www.zsh.org/) / Bash + [Starship](https://starship.rs/) + `zsh-autosuggestions` & `zsh-syntax-highlighting`                                                                 |
| **File Manager**     | [Yazi](https://yazi-rs.github.io/) (terminal)                                                                                                                                             |
| **Image Viewer**     | [imv](https://sr.ht/~exec64/imv/) (Wayland native)                                                                                                                                        |
| **PDF Viewer**       | [Zathura](https://pwmt.org/projects/zathura/) (`zathura-pdf-mupdf`, default via `xdg-open`)                                                                                               |
| **System Monitor**   | [bottom](https://github.com/ClementTsang/bottom) (`btm`)                                                                                                                                  |
| **System Info**      | [Fastfetch](https://github.com/fastfetch-cli/fastfetch)                                                                                                                                   |
| **App Launcher**     | [Fuzzel](https://codeberg.org/dnkl/fuzzel) (Wayland native, icon-free)                                                                                                                    |
| **Screenshots**      | `grim` + `slurp` + [Satty](https://github.com/gabm/Satty)                                                                                                                                 |
| **Clipboard**        | [cliphist](https://github.com/sentriz/cliphist) + `wl-clipboard` (via Fuzzel dmenu)                                                                                                       |
| **Status Bar**       | [Waybar](https://github.com/Alexays/Waybar) (with dynamic solar-cycle clock)                                                                                                              |
| **Wallpaper & Lock** | [hyprpaper](https://wiki.hypr.land/Hypr-Ecosystem/hyprpaper/) + [hyprlock](https://wiki.hypr.land/Hypr-Ecosystem/hyprlock/) + [hypridle](https://wiki.hypr.land/Hypr-Ecosystem/hypridle/) |
| **Notifications**    | [Dunst](https://dunst-project.org/) + `libnotify`                                                                                                                                         |
| **Audio**            | PipeWire + WirePlumber + [wiremix](https://github.com/tsowell/wiremix) (TUI)                                                                                                              |
| **Bluetooth**        | BlueZ + [bluetui](https://github.com/pythops/bluetui) (TUI)                                                                                                                               |
| **Editor**           | [Zed](https://zed.dev/) (GPU-accelerated via Vulkan)                                                                                                                                      |
| **API & Load CLI**   | [Hurl](https://hurl.dev/), [websocat](https://github.com/vi/websocat), [grpcurl](https://github.com/fullstorydev/grpcurl), [oha](https://github.com/hatoo/oha)                            |
| **Package Maint.**   | `pacman` + `pacman-contrib` (`paccache`) + `reflector` + `yay-bin`                                                                                                                        |
| **Hardware**         | AMD Ryzen 5 7500F, NVIDIA GeForce RTX 5070, 32 GB RAM                                                                                                                                     |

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

## Core Configurations

**Editor & API Testing Workflow (Zed + CLI Stack)**

- **Deployment:** `stow zed aliases`
- **Aesthetics:** Minimalist monochrome carbon theme built on `#121212` with custom keybindings (`keymap.json`) and task runner (`tasks.json`).
- **CLI API Stack:** Pure terminal testing via `hurl` (`ht`, `hv`), `websocat` (`ws`), `grpcurl` (`grpc`), and HTTP benchmarking via `oha` (`bench`), integrated directly into Zed tasks (`Ctrl+Alt+R` / `Ctrl+Alt+V`).

**Shell Prompt & Aliases (Starship + Zsh/Bash)**

- **Deployment:** `stow starship zsh bash aliases`
- **Prompt:** Resize-safe left-aligned two-line Minimalist prompt (`starship.toml`) with inline command duration and clock (no `right_format` wrapping issues when tiling/resizing windows).
- **Cross-Platform Zsh & Helpers:** Automatic plugin discovery across Arch Linux (`/usr/share/zsh/plugins`) and macOS (`/opt/homebrew/share`), unified `reload`, `setbg` wallpaper switcher, and interactive `fzf`-powered `ahelp()` command browser styled in `#121212` / `#e5e5e5`.
- **Arch Maintenance:** Fast mirror sorting (`mirrors` via `reflector`) and full system + AUR upgrade with automatic cache pruning (`archup` via `yay-bin` + `paccache`).

**App Launcher & dmenu (Fuzzel)**

- **Deployment:** `stow fuzzel`
- **Aesthetics:** Pure Wayland (`layer=overlay`), icon-free (`icons-enabled=no`) with dynamic height (`minimal-lines=yes`), opaque `#121212` background, `#262626` border, and `#88ab92` match highlights.
- **Usage:** Mapped to `SUPER + SPACE` for apps (encapsulating TUI tools in `kitty -e`) and `dmenu` backend for `cliphist`.

**Screenshots & Clipboard Workflow**

- **Deployment:** `stow satty` + `hypr/config/keybinds.lua` & `rules.lua`
- **Capture Pipeline:** `grim` + `slurp` piped into **Satty** (`SUPER + C` for region, `SUPER + SHIFT + C` for fullscreen, `SUPER + CTRL + C` for direct RAM copy).
- **Window Rules:** Satty opens as a centered floating window (`75% 75%`) with a muted Minimalist annotation palette (`#c97a7e`, `#879cb8`, `#c7ab7a`, `#8fb399`, `#e5e5e5`, `#121212`).
- **Clipboard History:** Persistent `cliphist` watchers for text and images, queried via `SUPER + SHIFT + V` and pruned via `SUPER + ALT + V` using `fuzzel --dmenu --with-nth=2`.

**Status Bar (Waybar)**

- **Deployment:** `stow waybar`
- **Aesthetics:** Opaque floating Carbon Black islands (`#121212`) with `#262626` borders and `8px` radius.
- **Dynamic Modules:**
  - **Workspaces:** 4 persistent minimalist indicators (`` active in `#f5f5f5`, `` occupied, `·` empty).
  - **Solar Clock (`custom/clock`):** Subtle border and icon tint shifts throughout the day (`06:00` Muted Teal dawn → `11:00` Muted Sand day → `17:00` Muted Rose sunset → `21:00` Muted Slate night), with a monthly calendar tooltip on hover and instant time/date toggle on left-click.
  - **Telemetry & Sensors:** Network bandwidth, CPU usage, CPU temperature (`k10temp` Tctl), RAM, PipeWire volume, Bluetooth, and system tray.

**File Manager (Yazi), Image Viewer (imv) & PDF Viewer (Zathura)**

- **Deployment:** `stow yazi imv zathura`
- **Aesthetics:** Native Minimalist `theme.toml` in Yazi, `#121212` / `#e5e5e5` overlay in `imv`, and matching dark recolor reading mode (`Ctrl+R`) in `zathurarc`.
- **Live Wallpaper Switching:** Pressing `g` then `w` inside Yazi runs `setbg` on the hovered image, updating the `~/.config/hypr/wallpapers/current` symlink and reloading `hyprpaper` on the fly without tracking wallpapers in Git.

**System Monitor (bottom) & System Info (Fastfetch)**

- **Deployment:** `stow bottom fastfetch`
- **Aesthetics:** Declarative `bottom.toml` layout (CPU, RAM/VRAM, Network, Temperatures, Disks, and Vim-navigable Processes) paired with a monochrome `fastfetch` summary.

**Notification Daemon (Dunst)**

- **Deployment:** `stow dunst`
- **Aesthetics:** Opaque `#121212` surface matching Waybar island geometry (`8px` radius, `1px` border), escalating to `#171717` with a Muted Rose (`#c97a7e`) border for critical alerts.

**Wallpaper, Screen Lock & Idle Management (hyprpaper + hyprlock + hypridle)**

- **Deployment:** `stow hypr`
- **Wallpaper Daemon (`hyprpaper.conf`):** IPC-enabled wallpaper service pointing to `~/.config/hypr/wallpapers/current`.
- **Lock Screen (`hyprlock.conf`):** Dynamic blurred live screenshot (`path = screenshot`) for seamless wallpaper independence, crisp `#e5e5e5` clock, reactive password ring, and a live Muted Sand Caps Lock indicator (`SUPER + ESCAPE`).
- **Idle Daemon (`hypridle.conf`):** Automatically locks the session via `loginctl lock-session` after 10 minutes of inactivity and powers down displays (`dpms off`) after 15 minutes without deep-sleep conflicts on NVIDIA RTX 50 hardware.

**Audio Server (PipeWire & wiremix)**

- **Dependencies:** `pipewire`, `wireplumber`, `pipewire-pulse`, `wiremix`.
- **Mixing:** Keyboard-driven `wiremix` TUI launched in a centered floating Kitty window (`audio-tui` class), also clickable from the Waybar volume module.

**Bluetooth Connectivity (bluetui)**

- **Dependencies:** `bluez`, `bluez-utils`, `upower`, `bluetui`.
- **System:** `Experimental = true` mode in `/etc/bluetooth/main.conf` for battery polling. `uhid` kernel module for BLE mice.
- **Interface:** Keyboard-driven `bluetui` TUI launched in a centered floating Kitty window (`bluetooth-tui` class) via `SUPER + B`.

---

## Repository Layout

```text
~/dotfiles/
├── .gitignore                       # Ignores OS-specific/auto-generated files & local wallpapers
├── .stow-local-ignore               # Prevents non-config files from being symlinked
├── README.md
├── aliases/
│   └── .aliases                     # Cross-platform shell aliases, setbg & custom helpers
├── bash/
│   └── .bashrc                      # Bash options & tools init (fzf, zoxide, starship, ble.sh)
├── bottom/
│   └── .config/bottom/
│       └── bottom.toml              # Declarative Minimalist system monitor
├── docs/
│   ├── arch_installation_roadmap.md
│   └── hyprland_cheat_sheet.md
├── dunst/
│   └── .config/dunst/
│       └── dunstrc                  # Minimalist notification alerts configuration
├── fastfetch/
│   └── .config/fastfetch/
│       └── config.jsonc             # Minimalist system fetch configuration
├── fuzzel/
│   └── .config/fuzzel/
│       └── fuzzel.ini               # Minimalist launcher & dmenu config
├── hypr/
│   └── .config/hypr/
│       ├── hypridle.conf            # Idle timeouts & DPMS screen power management
│       ├── hyprland.lua             # Global WM configuration centralized
│       ├── hyprlock.conf            # Dynamic blurred screenshot lock screen
│       ├── hyprpaper.conf           # IPC wallpaper daemon pointing to wallpapers/current
│       ├── config/                  # Modular Lua config (theme, keybinds, rules...)
│       └── wallpapers/              # Local wallpapers (gitignored) + current symlink
├── imv/
│   └── .config/imv/
│       └── config                   # Minimalist Wayland image viewer configuration
├── kitty/
│   └── .config/kitty/
│       ├── kitty.conf               # Terminal configuration
│       └── minimalist.conf          # Monochrome Carbon color theme
├── satty/
│   └── .config/satty/
│       └── config.toml              # Screenshot annotation tool & muted palette
├── starship/
│   └── .config/
│       └── starship.toml            # Resize-safe left-aligned Minimalist prompt
├── waybar/
│   └── .config/waybar/
│       ├── config.jsonc             # Wayland status bar
│       ├── style.css                # Minimalist Neutral Islands HUD stylesheet
│       └── scripts/
│           └── clock-cycle.sh       # Solar-cycle clock & calendar tooltip script
├── yazi/
│   └── .config/yazi/
│       ├── init.lua
│       ├── keymap.toml              # Includes `g w` wallpaper switcher via setbg
│       ├── theme.toml               # Monochrome Carbon & muted semantic theme
│       └── yazi.toml                # Yazi core configuration
├── zathura/
│   └── .config/zathura/
│       └── zathurarc                # Minimalist PDF viewer configuration
├── zed/
│   └── .config/zed/
│       ├── keymap.json              # Custom editor & task runner keybindings
│       ├── settings.json            # LSP configurations, UI, and editor settings
│       ├── tasks.json               # CLI task definitions (Hurl, etc.)
│       └── themes/                  # Minimalist Zed theme
└── zsh/
    └── .zshrc                       # Cross-platform Zsh config (Arch Linux & macOS)
```
