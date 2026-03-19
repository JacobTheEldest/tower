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
#   - ptyxis            (terminal emulator)
#   - mako              (notification daemon)
#   - fuzzel            (application launcher)
#   - swaylock          (lock screen)
#   - fcitx5            (input method framework)
#   - Wayland support   (portals, Qt/GTK Wayland, clipboard, KDE frameworks)
#   - chezmoi           (dotfile management)
#   - uupd              (UBlue update tool)
###############################################################################

# Source helper functions
# shellcheck source=/dev/null
source /ctx/build/copr-helpers.sh

echo "::group:: Add Terra repository"

# Terra provides maple-fonts and xdg-terminal-exec-nautilus.
# NOTE FOR REVIEWER: maple-fonts (Maple Mono NF) is installed as the default
# monospace font. You may want to swap this for another Nerd Font such as
# JetBrains Mono, Iosevka, or Cascadia Code — see custom/niri/profile.d/font-settings.sh.
FEDORA_MAJOR="$(rpm -E %fedora)"
dnf5 -y install \
    "https://repos.fyralabs.com/terra${FEDORA_MAJOR}/terra-release-${FEDORA_MAJOR}.noarch.rpm" \
    || dnf5 -y config-manager addrepo \
        --from-repofile="https://repos.fyralabs.com/terra${FEDORA_MAJOR}/terra.repo"

echo "::endgroup::"

echo "::group:: Install niri window manager"

# Stable niri builds from Ivan Molodetskikh's COPR
copr_install_isolated "yalter/niri" niri

echo "::endgroup::"

echo "::group:: Install DankMaterialShell (DMS) and greetd"

# dms-greeter's dependency quickshell lives in avengemedia/dms-git, so both
# COPRs must be enabled together for the install transaction.
dnf5_repo_danklinux="copr:copr.fedorainfracloud.org:avengemedia:danklinux"
dnf5_repo_dms_git="copr:copr.fedorainfracloud.org:avengemedia:dms-git"

dnf5 -y copr enable avengemedia/danklinux
dnf5 -y copr enable avengemedia/dms-git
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

echo "::group:: Install uupd (UBlue update tool)"

copr_install_isolated "ublue-os/packages" uupd

echo "::endgroup::"

echo "::group:: Install Wayland support packages"

dnf5 -y install \
    ptyxis \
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
    qt6ct \
    xdg-user-dirs \
    xdg-utils \
    fastfetch \
    chezmoi \
    maple-fonts

echo "::endgroup::"

echo "::group:: Install KDE framework deps for DMS/quickshell rendering"

# quickshell uses these KDE framework libs for proper theming and image support.
dnf5 -y install \
    kf6-kimageformats \
    kf6-kirigami \
    kf6-qqc2-desktop-style \
    plasma-breeze

echo "::endgroup::"

echo "::group:: Copy niri system configuration"

# System-default niri KDL config — users include this from ~/.config/niri/config.kdl
# and override via ~/.config/niri/local.kdl. Do not edit the files under this path.
NIRI_SYSTEM_DIR="/usr/share/holdfast/niri"
mkdir -p "${NIRI_SYSTEM_DIR}/includes"
cp /ctx/custom/niri/system-config/holdfast.kdl "${NIRI_SYSTEM_DIR}/"
cp /ctx/custom/niri/system-config/includes/*.kdl "${NIRI_SYSTEM_DIR}/includes/"

# greetd display manager configuration
mkdir -p /etc/greetd
cp /ctx/custom/niri/greetd-config.toml /etc/greetd/config.toml

# Environment variable overrides for all login shells
mkdir -p /etc/profile.d
cp /ctx/custom/niri/profile.d/*.sh /etc/profile.d/

# XDG terminal preference — xdg-terminal-exec reads this to know which terminal to open
mkdir -p /etc/xdg
cp /ctx/custom/niri/xdg-terminals.list /etc/xdg/xdg-terminals.list

# DMS CLI policy — block dangerous greeter reconfiguration commands
mkdir -p /usr/share/dms
cp /ctx/custom/niri/dms-cli-policy.json /usr/share/dms/cli-policy.json

# fastfetch configuration
mkdir -p /usr/share/holdfast
cp /ctx/custom/niri/fastfetch.jsonc /usr/share/holdfast/fastfetch.jsonc

# MOTD/welcome banner
install -m 0755 /ctx/custom/niri/bin/holdfast-motd /usr/local/bin/holdfast-motd

# Flatpak preinstall list for niri variant
mkdir -p /etc/flatpak/preinstall.d
cp /ctx/custom/niri/flatpaks/*.preinstall /etc/flatpak/preinstall.d/

echo "::endgroup::"

echo "::group:: Configure systemd services"

# Use greetd instead of any other display manager
systemctl enable greetd.service
systemctl mask gdm.service || true

echo "::endgroup::"

shopt -u nullglob

echo "Niri build complete!"
