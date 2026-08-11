#!/bin/bash

MOUNT_DIR="$HOME/Phone"

check_phone_connected() {
    if ! lsusb | grep -i -E "2e04|hmd|nokia" > /dev/null; then
        echo "❌ Phone USB se connected nahi hai."
        echo "👉 Pehle phone connect karo."
        echo "👉 Phone unlock karo."
        echo "👉 USB option mein File Transfer / MTP select karo."
        return 1
    fi
    return 0
}

connect_phone() {
    echo "=========================================="
    echo "📱 Phone Connect Process Started"
    echo "=========================================="

    echo "🔍 Phone USB check ho raha hai..."
    check_phone_connected || exit 1

    echo "🔄 Old broken mount clean ho raha hai..."

    fusermount -uz "$MOUNT_DIR" >/dev/null 2>&1
    sudo umount -l "$MOUNT_DIR" >/dev/null 2>&1
    killall gvfsd-mtp >/dev/null 2>&1
    killall gvfsd >/dev/null 2>&1

    sleep 1

    echo "📁 Mount folder ready ho raha hai..."

    rm -rf "$MOUNT_DIR" >/dev/null 2>&1
    mkdir -p "$MOUNT_DIR"

    echo "📱 Phone connect ho raha hai..."
    echo "👉 Phone unlock rakho."
    echo "👉 USB option mein File Transfer / MTP select karo."
    echo ""

    jmtpfs "$MOUNT_DIR" >/dev/null 2>&1

    if [ $? -eq 0 ]; then
        echo "✅ Phone successfully connected!"
        echo "📂 Opening File Manager..."
        thunar "$MOUNT_DIR" >/dev/null 2>&1 &
    else
        echo "❌ Phone connect nahi hua."
        echo "Check karo:"
        echo "1. USB cable data cable hai ya nahi"
        echo "2. Phone unlock hai ya nahi"
        echo "3. File Transfer / MTP selected hai ya nahi"
        echo "4. Phone dobara unplug/plug karke try karo"
    fi
}

disconnect_phone() {
    echo "=========================================="
    echo "🔌 Phone Disconnect Process Started"
    echo "=========================================="

    fusermount -uz "$MOUNT_DIR" >/dev/null 2>&1
    sudo umount -l "$MOUNT_DIR" >/dev/null 2>&1

    echo "✅ Phone safely disconnected."
}

restart_phone() {
    echo "=========================================="
    echo "🔁 Phone Reconnect Process Started"
    echo "=========================================="

    disconnect_phone
    sleep 2
    connect_phone
}

status_phone() {
    echo "=========================================="
    echo "📊 Phone Mount Status"
    echo "=========================================="

    if mount | grep "$MOUNT_DIR" > /dev/null; then
        echo "✅ Phone mounted hai:"
        echo "$MOUNT_DIR"
    else
        echo "❌ Phone mounted nahi hai."
    fi

    echo ""
    echo "🔍 USB devices:"
    lsusb | grep -i -E "2e04|hmd|nokia" || echo "Phone USB list mein show nahi ho raha."
}

help_menu() {
    echo "=========================================="
    echo "📱 Phone MTP Manager"
    echo "=========================================="
    echo "Use:"
    echo "  phone on        → Phone connect/mount"
    echo "  phone off       → Phone disconnect/unmount"
    echo "  phone restart   → Phone reconnect/reset"
    echo "  phone status    → Phone mount status check"
    echo "=========================================="
}

case "$1" in
    on)
        connect_phone
        ;;
    off)
        disconnect_phone
        ;;
    restart)
        restart_phone
        ;;
    status)
        status_phone
        ;;
    *)
        help_menu
        ;;
esac
