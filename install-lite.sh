#!/bin/sh
# SideBot Lite Installer (for iPhone 11 / XR / older devices)
set -e
DIR="$HOME/sidebot-local"
mkdir -p "$DIR"
cd "$DIR"
echo "⬇️ Downloading SideBot Lite..."
wget -qO /tmp/sidebot-lite.tar.gz "https://raw.githubusercontent.com/Sideb0t/Sidebot/main/bot-update-lite.tar.gz"
tar -xzf /tmp/sidebot-lite.tar.gz -C "$DIR"
rm -f /tmp/sidebot-lite.tar.gz
printf 'lite\n' > "$DIR/update_channel.txt"
chmod +x "$DIR/sideloader" "$DIR/start.sh" 2>/dev/null || true
echo "✅ SideBot Lite installed in $DIR! Starting..."
sh "$DIR/start.sh"
