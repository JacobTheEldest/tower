#!/usr/bin/bash

set -eoux pipefail

shopt -s nullglob

###############################################################################
# Niri Desktop Build Script
###############################################################################
# Installs and configures the niri Wayland compositor and supporting stack:
#
#   - niri              (window manager, COPR yalter/niri)
#   - greetd            (display manager, Fedora repos)
#   - DankMaterialShell (shell + greeter, COPR avengemedia/danklinux
#                        and avengemedia/dms-git)
#   - foot              (terminal emulator)
#   - mako              (notification daemon)
#   - fuzzel            (application launcher)
#   - swaylock          (lock screen)
#   - fcitx5            (input method framework)
#   - Wayland support   (portals, Qt/GTK Wayland, clipboard tools)
###############################################################################

# Source helper functions
# shellcheck source=/dev/null
source /ctx/build/copr-helpers.sh

echo "::group:: Install niri window manager"

# Stable niri builds from Ivan Molodetskikh's COPR
copr_install_isolated "yalter/niri" niri

echo "::endgroup::"

echo "::group:: Install DankMaterialShell (DMS) and greetd"

# dms-greeter's dependency quickshell lives in avengemedia/dms-git, so we must
# enable both COPRs together during the single install transaction.
dnf5_repo_danklinux="copr:copr.fedorainfracloud.org:avengemedia:danklinux"
dnf5_repo_dms_git="copr:copr.fedorainfracloud.org:avengemedia:dms-git"

dnf5 -y copr enable avengemedia/danklinux
dnf5 -y copr enable avengemedia/dms-git
# Disable immediately — we enable per-transaction with --enablerepo below
dnf5 -y copr disable avengemedia/danklinux
dnf5 -y copr disable avengemedia/dms-git

dnf5 -y install \
    --enablerepo="${dnf5_repo_danklinux}" \
    --enablerepo="${dnf5_repo_dms_git}" \
    greetd \
    dms \
    dms-cli \
    dms-greeter \
    dgop \
    dsearch \
    quickshell-git

echo "::endgroup::"

echo "::group:: Install Wayland support packages"

dnf5 -y install \
    foot \
    mako \
    fuzzel \
    swaylock \
    wl-clipboard \
    grim \
    slurp \
    xdg-desktop-portal-gnome \
    polkit-gnome \
    fcitx5 \
    fcitx5-gtk \
    fcitx5-qt \
    fcitx5-autostart \
    xwayland \
    brightnessctl \
    playerctl \
    network-manager-applet \
    iio-sensor-proxy \
    qt6-qtwayland \
    qt5-qtwayland \
    xdg-user-dirs \
    xdg-utils

echo "::endgroup::"

echo "::group:: Copy niri system configuration"

# greetd display manager configuration
mkdir -p /etc/greetd
cp /ctx/custom/niri/greetd-config.toml /etc/greetd/config.toml

# Environment variable overrides loaded for all login shells
mkdir -p /etc/profile.d
cp /ctx/custom/niri/profile.d/*.sh /etc/profile.d/

# Flatpak preinstall list for niri variant
mkdir -p /etc/flatpak/preinstall.d
cp /ctx/custom/niri/flatpaks/*.preinstall /etc/flatpak/preinstall.d/

echo "::endgroup::"

echo "::group:: Configure systemd services"

# Use greetd instead of the default display manager
systemctl enable greetd.service

# Mask GNOME display manager if present (base-main won't have it, but be safe)
systemctl mask gdm.service || true

echo "::endgroup::"

shopt -u nullglob

echo "Niri build complete!"
