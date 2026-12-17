#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/io.github.yeager.LogViewer.svg" "$destination/share/icons/hicolor/scalable/apps/io.github.yeager.LogViewer.svg"
install -Dm644 "$root/data/icons/log-viewer.svg" "$destination/share/icons/hicolor/scalable/apps/log-viewer.svg"
install -Dm644 "$root/data/icons/se.danielnylander.log-viewer.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.log-viewer.svg"
install -Dm644 "$root/data/io.github.yeager.LogViewer.desktop" "$destination/share/applications/io.github.yeager.LogViewer.desktop"
install -Dm644 "$root/data/se.danielnylander.log-viewer.desktop" "$destination/share/applications/se.danielnylander.log-viewer.desktop"
