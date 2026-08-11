#!/bin/bash
# ============================================================
# Installer for Phone Connect Script (Linux Mint / XFCE)
# ============================================================
# Installs dependencies, copies phone.sh to /usr/local/bin/phone,
# and makes it executable so you can just run: phone on

set -e

echo "=========================================="
echo "📱 Phone Connect Script — Installer"
echo "=========================================="

# 1. Check/install dependencies
echo ""
echo "🔍 Checking dependencies (jmtpfs, thunar, usbutils)..."

MISSING=()
command -v jmtpfs >/dev/null 2>&1 || MISSING+=("jmtpfs")
command -v thunar >/dev/null 2>&1 || MISSING+=("thunar")
command -v lsusb   >/dev/null 2>&1 || MISSING+=("usbutils")

if [ ${#MISSING[@]} -ne 0 ]; then
    echo "📦 Installing missing packages: ${MISSING[*]}"
    sudo apt update
    sudo apt install -y "${MISSING[@]}"
else
    echo "✅ All dependencies already installed."
fi

# 2. Install the script
echo ""
echo "📁 Installing phone.sh to /usr/local/bin/phone ..."
sudo cp "$(dirname "$0")/phone.sh" /usr/local/bin/phone
sudo chmod +x /usr/local/bin/phone

echo ""
echo "✅ Installation complete!"
echo ""
echo "Usage:"
echo "  phone on        → Connect/mount phone"
echo "  phone off       → Disconnect/unmount phone"
echo "  phone restart   → Reconnect/reset"
echo "  phone status    → Check mount status"
echo "=========================================="
