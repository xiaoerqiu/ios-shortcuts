#!/bin/bash
# 把 restart.plist 编译并签名成可安装的 .shortcut（需要 macOS 12+，已登录 iCloud，且联网）
set -euo pipefail
cd "$(dirname "$0")/restart-iphone"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
plutil -lint restart.plist
plutil -convert binary1 -o "$tmp/restart.shortcut" restart.plist
shortcuts sign --mode anyone --input "$tmp/restart.shortcut" --output "一键重启.shortcut"
echo "已生成：restart-iphone/一键重启.shortcut"
