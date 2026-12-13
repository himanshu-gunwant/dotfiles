# Source Build Notes

## Quickshell (`/usr/local/bin/quickshell`)

`quickshell` was built from source and installed to `/usr/local/bin/quickshell` (with `qs` symlinked to `/usr/local/bin/quickshell`).

- **Upstream repository:** `https://github.com/quickshell-mirror/quickshell.git`
- **Commit:** `c6a516096dd84d5255b409482eb4bf740b952f88`
- **Build configuration:**
  - `CMAKE_BUILD_TYPE=Release`
  - `CMAKE_INSTALL_PREFIX=/usr/local`
  - `BUILD_TESTING=OFF`
  - `USE_JEMALLOC=ON`

### Rebuild Commands

```bash
git clone https://github.com/quickshell-mirror/quickshell.git ~/quickshell
cd ~/quickshell
git checkout c6a516096dd84d5255b409482eb4bf740b952f88
cmake -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=/usr/local \
  -DBUILD_TESTING=OFF \
  -DUSE_JEMALLOC=ON
cmake --build build
sudo cmake --install build
sudo ln -sf /usr/local/bin/quickshell /usr/local/bin/qs
```

## Caelestia Shell (`home/.config/quickshell/caelestia`)

- Upstream reference: `https://github.com/caelestia-dots/shell`
- My active QML shell in `home/.config/quickshell/caelestia/` includes local UI/service tweaks directly in the copied config directory, so copying `home/.config/quickshell/caelestia` directly preserves those changes without needing to reapply patches.
