# Restore Guide (Clean CachyOS Install -> Current Setup)

This guide is written so either I or an AI agent can restore my complete environment from a clean **CachyOS (Btrfs + Limine)** installation in a single structured pass.

> [!WARNING]
> Review hardware-specific configs (`system/etc/modprobe.d/`, `system/etc/udev/rules.d/`, `system/etc/coolercontrol/`, `home/.config/omen-hub/`) before applying on non-HP OMEN or non-NVIDIA laptops.

---

## 1. Update System & Install Packages

```bash
sudo pacman -Syu --needed base-devel git cmake ninja uv paru

# Install official repo packages (skip hardware/driver conflicts if on different hardware)
sudo pacman -S --needed - < manifests/pkglist-repo.txt

# Install AUR / foreign packages
paru -S --needed - < manifests/pkglist-aur.txt

# Install Python CLI tools via uv
uv tool install hyprmod
uv tool install hypruse
```

*(Ensure `~/.local/bin` is on `PATH`, which `home/.zshrc` and `home/.bashrc` already configure.)*

---

## 2. Build & Install Quickshell from Source

Follow [`manifests/build-notes.md`](manifests/build-notes.md) to build `/usr/local/bin/quickshell` at the exact commit (`c6a516096dd84d5255b409482eb4bf740b952f88`) and symlink `/usr/local/bin/qs`.

---

## 3. Restore User Configs & Assets (`home/` -> `$HOME`)

Copy (or symlink) everything inside `home/` into `$HOME`:

```bash
rsync -av home/ "$HOME/"
chmod +x "$HOME/.local/bin/set-video-wallpaper"
chmod +x "$HOME/.config/hypr/scripts/mpvpaper-autopause.sh"
```

### Optional Post-Restore Tweaks
- **Weather location:** Set your preferred coordinates in `~/.config/caelestia/shell.json` (`services.weatherLocation`), which is blank in this public repo.
- **Video wallpaper:** Run after starting Hyprland (or once `caelestia` + `ffmpeg` are available):
  ```bash
  "$HOME/.local/bin/set-video-wallpaper" "$HOME/Wallpapers/pokemon.mp4"
  ```

---

## 4. Restore System Configs (`system/` -> `/`)

### 4.1 Limine & Kernel Cmdline (Substitute Current Root UUID!)

Do **not** copy a hardcoded UUID from another machine. Inject the current install's root partition UUID into `system/etc/default/limine.template`:

```bash
ROOT_UUID="$(findmnt -no UUID /)"
sed "s/__ROOT_UUID__/${ROOT_UUID}/g" system/etc/default/limine.template | sudo tee /etc/default/limine > /dev/null
```

Then copy the remaining bootloader & initramfs configs:

```bash
sudo cp -a system/etc/limine-entry-tool.conf /etc/
sudo cp -a system/etc/limine-snapper-sync.conf /etc/
sudo cp -a system/etc/mkinitcpio.conf /etc/
sudo cp -a system/etc/mkinitcpio.conf.d/* /etc/mkinitcpio.conf.d/
sudo cp -a system/etc/plymouth/* /etc/plymouth/
sudo cp -a system/etc/environment /etc/
```

### 4.2 GPU, Greeter, Input & Cooling

```bash
sudo cp -a system/etc/modprobe.d/* /etc/modprobe.d/
sudo cp -a system/etc/udev/rules.d/* /etc/udev/rules.d/
sudo cp -a system/etc/X11/xorg.conf.d/* /etc/X11/xorg.conf.d/
sudo cp -a system/etc/greetd/* /etc/greetd/
sudo cp -a system/etc/coolercontrol/* /etc/coolercontrol/
sudo cp -a system/usr/local/bin/* /usr/local/bin/
sudo chmod +x /usr/local/bin/mkinitcpio /usr/local/bin/remove-nvidia
```

---

## 5. Enable Systemd Services & Rebuild Initramfs/Boot Entries

Reference `manifests/systemd-enabled.txt`, and enable the core desktop/system units:

```bash
sudo systemctl enable --now NetworkManager.service
sudo systemctl enable greetd.service
sudo systemctl enable coolercontrold.service
sudo systemctl enable limine-snapper-sync.service
sudo systemctl enable nvidia-powerd.service
sudo systemctl enable ananicy-cpp.service
sudo systemctl enable ufw.service
```

*(Note: `ly@tty2.service` and `greetd.service` are both listed in the snapshot; `greetd` with `noctalia-greeter-session` is the active display manager. Skip `omen-hub-daemon.service` unless its daemon binary/unit is installed separately.)*

Finally, regenerate initramfs and update Limine entries:

```bash
sudo udevadm control --reload-rules
sudo limine-mkinitcpio
```

Reboot to activate kernel parameters, `modprobe.d` options, `udev` GPU power rules, and the Noctalia greeter.
