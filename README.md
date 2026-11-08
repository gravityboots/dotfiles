# graviton — CachyOS + Hyprland

![screenshot](assets/screenshot.png)

A dual-boot CachyOS rice built around **Hyprland (Lua config)** and **Noctalia v5**: scrolling layout, squircle windows, video wallpapers, and a one-key game mode. Managed with [yadm](https://yadm.io).

| | |
|---|---|
| **OS** | CachyOS (btrfs + snapper), dual-boot with Windows |
| **WM** | Hyprland 0.56, modular Lua config, scrolling layout |
| **Shell** | [Noctalia](https://github.com/noctalia-dev/noctalia) v5 (bar, launcher, control center, lockscreen, notifications, polkit) |
| **Wallpapers** | [gwallcards](https://github.com/gravityboots/gwallcards) + [gSlapper](https://github.com/Nomadcxx/gSlapper) (images, gifs, videos) |
| **Overview / Alt-Tab** | scrolloverview (hyprpm) · [snappy-switcher](https://github.com/OpalAayan/snappy-switcher) |
| **Terminal** | kitty + zsh (cachyos-zsh-config, p10k) |
| **Files / Editor** | Nautilus · Neovim (LazyVim) · VSCodium |
| **Theme** | Tokyonight-Dark GTK · Kvantum (Qt) · macOS cursor · GeistMono Nerd Font |
| **Boot** | rEFInd (refind-black) + Secure Boot via sbctl |

---

## Layout

```
~/.config/hypr/hyprland.lua      entry point, requires config/*.lua
~/.config/hypr/config/           variables, monitors, environment, appearance, layout,
                                 input, binds, plugins, gestures, windowrules, layerrules, autostart
~/.config/noctalia/config.toml   Noctalia v5 (bars, plugins, plugin sources)
~/.config/{kitty,nvim,fastfetch,btop,starship.toml,snappy-switcher,swappy,gtk-3.0,gtk-4.0}
~/.local/bin/                    gamemode-toggle.sh, rice_flex*.sh, paccache-clear, …
~/.local/share/applications/     launcher overrides (kitty, zen, termius)
~/systemconfigs/                 files that live outside $HOME (see below)
```

`~/systemconfigs/`: `pkglist-pacman.txt`, `pkglist-aur.txt`, `dconf-dump.txt`, rEFInd config + themes, pacman hooks, `esp-sync`, `restore.sh`.

---

## Install

> Assumes a fresh CachyOS install on btrfs with Hyprland selected. Read before running — some of this is hardware-specific (HP Victus, AMD + NVIDIA hybrid).

**1. Dotfiles**
```bash
sudo pacman -S --needed git yadm
yadm clone https://github.com/gravityboots/dotfiles.git
yadm status                      # files that already existed show as modified
yadm checkout -- "$HOME"         # overwrite them with the repo versions
chmod +x ~/.local/bin/*
```

**2. Packages** (official + AUR, through yay; prune hardware/personal apps first)
```bash
yay -S --needed - < ~/systemconfigs/pkglist-pacman.txt
```
Not in the lists: **snappy-switcher** — install from its repo.

**3. Hyprland plugin**
```bash
hyprpm update
hyprpm add <scrolloverview-repo-url>
hyprpm enable scrolloverview
```
`autostart.lua` runs `hyprpm reload -n` on login.

**4. Noctalia plugins** — the sources (official, community, gwallcards) are already in `config.toml`; Noctalia fetches them on start. Install **gslapper** (AUR, in the list) for video wallpapers.

**5. Theming**
```bash
dconf load / < ~/systemconfigs/dconf-dump.txt
gsettings set org.gnome.desktop.interface text-scaling-factor 1.2   # pairs with QT_SCALE_FACTOR=1.2
```
Then pick the Kvantum theme in `kvantummanager`. GTK theme, cursor and fonts come from the tracked `gtk-*/settings.ini`.

**6. Services**
```bash
sudo systemctl enable --now bluetooth power-profiles-daemon
systemctl --user enable --now ssh-agent
```

**7. Boot chain (optional — rEFInd + Secure Boot)**

The ESP is at `/boot/efi`; kernels live on btrfs in `/boot`. A pacman hook runs `esp-sync`, which copies the kernel, initramfs and microcode to `/boot/efi/EFI/cachyos/` on every update and records the version in `/var/lib/esp-kernel.version`. `.zshrc` warns if that copy is out of date.

```bash
sudo pacman -S --needed refind sbctl
sudo refind-install
# edit ~/systemconfigs/boot/efi/EFI/refind/refind.conf first:
#   CachyOS entry → root=UUID=<your root UUID>   (blkid)
#   Windows entry → volume <your Windows ESP PARTUUID>
~/systemconfigs/restore.sh       # hooks, esp-sync, refind.conf, themes
sudo esp-sync                    # first kernel copy
```
Secure Boot (setup mode enabled in BIOS):
```bash
sudo sbctl create-keys
sudo sbctl enroll-keys -m        # -m keeps Microsoft keys for Windows
sudo sbctl sign-all              # zz-sbctl.hook re-signs after updates
sudo sbctl verify
```
Reboot, enable Secure Boot, pick CachyOS in rEFInd.

---

## Keybinds

`SUPER /` opens the full cheatsheet (Noctalia plugin).

| Keys | Action |
|---|---|
| `SUPER` / `SUPER Space` | Launcher |
| `SUPER Return` · `SUPER Shift Return` | kitty · floating kitty |
| `SUPER E` | Nautilus |
| `SUPER D` · `SUPER N` · `SUPER I` | Control center · notifications · settings |
| `SUPER W` | gwallcards |
| `SUPER V` · `SUPER .` | Clipboard · emoji |
| `SUPER Tab` · `ALT Tab` | Overview · window switcher |
| `SUPER Shift G` | Game mode toggle |
| `SUPER L` / `SUPER Esc` · `SUPER Shift L` | Session menu · next-boot selector |
| `SUPER Q` · `SUPER F` · `SUPER Shift Space` | Close · fullscreen · float |
| `SUPER [ ]` · `SUPER Shift [ ]` · `SUPER Ctrl [ ]` | Scroll columns · swap · resize |
| `SUPER 1–0` · `SUPER Shift 1–0` | Workspace · move window |
| `SUPER S` · `SUPER Shift S` | Scratchpad · send to scratchpad |
| `Print` (+`Shift` to edit in swappy) | Region · `SUPER` output · `Ctrl` window |
| `SUPER Shift R` | Screen record |

## Game mode

`~/.local/bin/gamemode-toggle.sh` (`SUPER Shift G`) switches to the `gamemode` Noctalia bar, sets the performance power profile, hides desktop widgets, enables caffeine + DND, and turns off Hyprland gaps, rounding, blur, shadows and animations. Toggling back runs `hyprctl reload` and restores everything. State lives in `$XDG_RUNTIME_DIR/gamemode.on`.

---

## Maintenance

```bash
# push changes
yadm add -u && yadm commit -m "…" && yadm push

# refresh system mirror before committing
pacman -Qqe > ~/systemconfigs/pkglist-pacman.txt
pacman -Qqm > ~/systemconfigs/pkglist-aur.txt
dconf dump / > ~/systemconfigs/dconf-dump.txt
sudo cp /etc/pacman.d/hooks/{95-cachyos-esp-copy,zz-sbctl}.hook ~/systemconfigs/etc/pacman.d/hooks/
sudo cp /boot/efi/EFI/refind/refind.conf ~/systemconfigs/boot/efi/EFI/refind/
sudo chown -R "$USER:" ~/systemconfigs

# clean caches
paccache-clear
```

## Notes & fixes

- **Kernel mismatch warning on login** → `sudo esp-sync` before rebooting, or rEFInd boots a stale kernel into emergency mode.
- **`hyprctl keyword` does nothing** → the config is Lua; use `hyprctl eval 'hl.config({...})'`.
- **Only one polkit agent can register** → don't autostart `polkit-gnome`/`polkit-kde`; Noctalia's agent handles prompts.
- **Bluetooth headphones stuck in mono/headset mode** → in `~/.config/wireplumber/wireplumber.conf.d/`, set `bluetooth.autoswitch-to-headset-profile = false`, connect from Linux, then `pactl set-card-profile <bluez_card> a2dp-sink` once (it's remembered).
- **Bluetooth across dual-boot** → pair on Linux, then on Windows, then copy the Windows link key (`chntpw`, `ControlSet001\Services\BTHPORT\Parameters\Keys\<adapter>`) into `/var/lib/bluetooth/<adapter>/<device>/info` with bluetoothd stopped. Never "forget" the device afterwards.
- **Windows drives read-only** → disable Fast Startup in Windows.
- **GTK4 apps lost blur** (GTK 4.22) → per-app launcher override with `env GDK_BACKEND=x11` until fixed upstream.
- **netbird** → keep its service disabled; it hijacks DNS.
- **Debug:** `noctalia msg status` · `journalctl --user -u wireplumber -b` · `hyprctl layers` (layer-rule namespaces) · `sudo sbctl verify`.

## Credits

[Hyprland](https://hypr.land) · [Noctalia](https://github.com/noctalia-dev/noctalia) and its plugin authors · [CachyOS](https://cachyos.org) · [gSlapper](https://github.com/Nomadcxx/gSlapper) · Wallcards by tonigineer (inspiration for gwallcards) · [snappy-switcher](https://github.com/OpalAayan/snappy-switcher) · [rEFInd](https://www.rodsbooks.com/refind/) · [rEFInd-minimal](https://github.com/EvanPurkhiser/rEFInd-minimal) / refind-black · [LazyVim](https://lazyvim.org)
