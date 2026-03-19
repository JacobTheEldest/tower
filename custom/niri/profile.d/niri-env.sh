#!/bin/sh
# Wayland session environment variables for the niri variant.
# Sourced by login shells to ensure correct behaviour for Qt, Electron,
# Java AWT, and cursor theming under a pure Wayland compositor.

# Qt — use qt6ct for consistent theming, Wayland backend, no server decorations
export QT_QPA_PLATFORM=wayland
export QT_QPA_PLATFORMTHEME=qt6ct
export QT_WAYLAND_DISABLE_WINDOWDECORATION=1
export QT_AUTO_SCREEN_SCALE_FACTOR=1

# Electron — use Ozone Wayland backend automatically
export ELECTRON_OZONE_PLATFORM_HINT=auto

# Java AWT — required for non-reparenting compositors
export _JAVA_AWT_WM_NONREPARENTING=1

# Cursor theming
export XCURSOR_THEME=Adwaita
export XCURSOR_SIZE=24
