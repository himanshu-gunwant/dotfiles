# My CachyOS + Hyprland Rice & System Configs

This repository is my personal backup of the CachyOS setup I daily-drive—covering my Hyprland + Caelestia/Quickshell desktop, Kitty animations, video wallpapers, terminal & app themes, Limine bootloader config, and hybrid NVIDIA GPU/fan tuning.

I keep everything structured cleanly here so I can either restore my setup myself or hand this repo to an AI agent on a fresh CachyOS install and get back to my exact environment in one pass.

---

## Screenshots

| Desktop & Caelestia Shell | Kitty + Fastfetch + Pokémon Sprite |
| :---: | :---: |
| ![Desktop Overview](assets/screenshots/desktop.png) | ![Terminal & Kitty](assets/screenshots/terminal.png) |

---

## What's Inside

- **Window Manager & Shell:**
  - **Hyprland** configured via `hyprmod` (`.lua` modules in `home/.config/hypr/`) with external HDMI scaling (`0.85`) and custom scripts (`mpvpaper-autopause.sh`).
  - **Quickshell + Caelestia** (`home/.config/quickshell/caelestia/` & `home/.config/caelestia/`) with my QML tweaks, dynamic material theming, and **Noctalia** greeter/color integration.
- **Wallpapers & Terminal Eye-Candy:**
  - **Video wallpapers** via `mpvpaper` + my `set-video-wallpaper` helper (`home/.local/bin/set-video-wallpaper`) and media in `home/Wallpapers/`.
  - **Kitty** (`home/.config/kitty/`) paired with 68 custom GIFs in `home/Customisations/Kitty/gifs/` and `home/.config/customisations/`.
  - **Shell & CLI tools:** `fish`, `zsh`, `starship`, `fastfetch` (custom ASCII art), `btop`, `cava`, `alacritty`, `foot`, `fuzzel`, `peaclock`, and `neo-matrix`.
- **App & Toolkit Theming:**
  - GTK 3/4, Qt5/Qt6 (`qt5ct`, `qt6ct`, `qtengine`, `kdeglobals`), `Bibata-Modern-Ice` cursor icons, Spicetify (`caelestia` theme), and Discord/Equibop themes (sanitized—no session data).
- **Bootloader, GPU & Thermal Tuning (`system/`):**
  - **Limine** + `limine-snapper-sync` + `mkinitcpio` configs (with root UUID templated for safe restores).
  - **NVIDIA hybrid GPU power management** (`modprobe.d` dynamic PM `0x02`, `udev` runtime PM rules, `.nvidia-settings-rc`).
  - **Cooling & fan curves** for my HP OMEN laptop (`coolercontrol` profiles + `omen-hub` config).

---

## Repository Structure

```text
.
├── README.md
├── SETUP.md                # Step-by-step & AI-agent restore instructions
├── assets/
│   └── screenshots/        # Screenshots for this README
├── manifests/
│   ├── build-notes.md      # Quickshell source commit & CMake build flags
│   ├── pkglist-repo.txt    # Explicit pacman repository packages
│   ├── pkglist-aur.txt     # AUR / foreign packages
│   ├── systemd-enabled.txt # Enabled systemd units
│   └── uv-tools.txt        # Python tools installed via uv
├── home/                   # User configs & assets mapped to $HOME
│   ├── Customisations/
│   ├── Wallpapers/
│   ├── .config/
│   ├── .local/
│   └── ...
└── system/                 # System-level configs mapped to /etc & /usr/local/bin
    ├── etc/
    └── usr/local/bin/
```

---

## Restoring on a Clean CachyOS Install

If you're setting this up manually—or pointing an AI coding agent at this repo on a fresh CachyOS installation—follow **[SETUP.md](SETUP.md)**. It includes exact package installs, source build steps for Quickshell, UUID substitution for Limine, service activation, and hardware caveats.

> [!NOTE]
> All secrets, authentication tokens, browser profiles, Discord `sessionData`, CoolerControl keys/passwords, and personal location coordinates have been stripped from this public backup.

---

## Assets & Credits

I do not own the wallpapers, Pokémon sprites/GIFs, icons, fonts, or third-party themes included in this repository—all rights belong to their respective creators and copyright holders. I've included them here solely as part of my personal desktop backup; if you are an original creator and want anything credited differently or removed, please reach out to me by email and I will take care of it right away.

---

## Author

- **Himanshu Gunwant**
- **Email:** [hello@himanshugunwant.com](mailto:hello@himanshugunwant.com)
- **Website:** [https://himanshugunwant.com](https://himanshugunwant.com)
