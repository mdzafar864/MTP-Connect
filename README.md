# 📱 Phone Connect Script

A simple, reliable Bash utility that fixes Android phone (MTP) connection issues on **Linux Mint (XFCE)** — no more broken mounts, stuck `gvfs` processes, or phones that just won't show up in the file manager.

[![Shell](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnu-bash&logoColor=white)]()
[![Platform](https://img.shields.io/badge/Platform-Linux%20Mint%20XFCE-87CF3E?logo=linuxmint&logoColor=white)]()
[![License](https://img.shields.io/badge/License-MIT-yellow)]()

---

## 📖 Why This Exists

On Linux Mint XFCE, connecting an Android phone over USB (MTP) often fails silently — the phone doesn't mount, the file manager doesn't detect it, or a leftover broken mount blocks the next connection attempt. Manually running `fusermount`, killing `gvfsd-mtp`, and remounting every time gets old fast.

**Phone Connect Script** automates the entire fix: it clears any stuck mounts, checks the phone is actually detected over USB, mounts it cleanly with `jmtpfs`, and opens it directly in Thunar — all with a single command.

## ✨ Features

- 🔍 Detects whether the phone is actually connected over USB before attempting to mount
- 🧹 Automatically cleans up broken/stale mounts and stuck `gvfs` processes
- 📂 Mounts the phone via `jmtpfs` and opens it in Thunar automatically
- 🔁 One-command restart if the connection misbehaves
- 📊 Quick status check — see mount state and USB detection at a glance
- 💬 Clear, human-readable output at every step (with helpful troubleshooting tips on failure)

## 🧰 Requirements

- Linux Mint (or any XFCE-based distro)
- [`jmtpfs`](https://github.com/JasonFerrara/jmtpfs) — MTP filesystem mounter
- `thunar` — XFCE's default file manager
- `usbutils` (for `lsusb`)

The installer script handles all of this for you.

## 🚀 Installation

```bash
git clone https://github.com/<your-username>/Phone-Connect-Script.git
cd Phone-Connect-Script
chmod +x install.sh
./install.sh
```

This installs dependencies (if missing) and places the script at `/usr/local/bin/phone`, so you can run it as a plain command from anywhere.

### Manual Install (alternative)

```bash
sudo apt install jmtpfs thunar usbutils
sudo cp phone.sh /usr/local/bin/phone
sudo chmod +x /usr/local/bin/phone
```

## 🖥️ Usage

```bash
phone on        # Connect / mount the phone
phone off       # Disconnect / unmount the phone
phone restart   # Disconnect and reconnect (fixes most stuck states)
phone status    # Check current mount status and USB detection
```

Running `phone` with no arguments (or any unrecognized one) shows the help menu.

### Example

```bash
$ phone on
==========================================
📱 Phone Connect Process Started
==========================================
🔍 Phone USB check ho raha hai...
🔄 Old broken mount clean ho raha hai...
📁 Mount folder ready ho raha hai...
📱 Phone connect ho raha hai...
👉 Phone unlock rakho.
👉 USB option mein File Transfer / MTP select karo.

✅ Phone successfully connected!
📂 Opening File Manager...
```

## ⚙️ How It Works

1. **Detection** — Checks `lsusb` output for known phone vendor identifiers before doing anything else.
2. **Cleanup** — Force-unmounts any existing/broken mount point and kills lingering `gvfsd`/`gvfsd-mtp` processes that often block a fresh MTP connection.
3. **Mount** — Creates a clean mount directory (`~/Phone`) and mounts the device using `jmtpfs`.
4. **Open** — Launches Thunar pointed at the mounted folder automatically on success.

## 🔧 Customizing for Your Phone

The USB detection pattern in `phone.sh` currently matches HMD/Nokia-branded devices:

```bash
lsusb | grep -i -E "2e04|hmd|nokia"
```

If your phone isn't detected, plug it in and run `lsusb` to find your device's vendor ID, then update the pattern in the `check_phone_connected()` function accordingly.

## 🐛 Troubleshooting

| Problem | Fix |
|---|---|
| "Phone USB se connected nahi hai" | Use a **data** cable (not charge-only), unlock the phone, and select **File Transfer / MTP** in the USB notification |
| Mount succeeds but Thunar doesn't open | Run `thunar ~/Phone` manually to check for a Thunar-specific issue |
| Phone was working, now stuck | Run `phone restart` to force a clean reconnect |
| Still not detected | Try a different USB port/cable, then `phone status` to confirm USB detection |

## 📜 License

Released under the [MIT License](LICENSE) — free to use, modify, and share.
