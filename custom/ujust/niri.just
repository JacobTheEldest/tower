# vim: set ft=make :
##############
### niri.just
##############
## Management commands for the niri Wayland compositor variant.
## These are installed on both the niri and GNOME builds; commands that
## require niri will fail gracefully if niri is not present.

# Reset niri configuration to defaults
[group('Niri')]
reset-niri:
    #!/usr/bin/bash
    source /usr/lib/ujust/ujust.sh
    NIRI_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/niri/config.kdl"
    if [[ ! -f "$NIRI_CONFIG" ]]; then
        echo "No niri config found at $NIRI_CONFIG — nothing to reset."
        exit 0
    fi
    echo "This will delete your niri configuration at $NIRI_CONFIG."
    if gum confirm "Reset niri config to defaults?"; then
        rm -f "$NIRI_CONFIG"
        echo "Config removed. Niri will generate a new default on next launch."
    else
        echo "No changes made."
    fi

# Edit the niri configuration file
[group('Niri')]
configure-niri:
    #!/usr/bin/bash
    NIRI_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/niri/config.kdl"
    mkdir -p "$(dirname "$NIRI_CONFIG")"
    if [[ ! -f "$NIRI_CONFIG" ]]; then
        echo "Generating default niri config..."
        niri --generate-config > "$NIRI_CONFIG"
    fi
    "${EDITOR:-nano}" "$NIRI_CONFIG"

# Reload niri configuration without restarting
[group('Niri')]
reload-niri:
    #!/usr/bin/bash
    if ! pgrep -x niri &>/dev/null; then
        echo "niri is not running."
        exit 1
    fi
    niri msg action do-screen-transition
    echo "Reloading niri config..."
    niri msg action reload-config
    echo "Done."

# Toggle iio-sensor-proxy for automatic screen rotation
[group('Niri')]
toggle-autorotation:
    #!/usr/bin/bash
    source /usr/lib/ujust/ujust.sh
    SERVICE="iio-sensor-proxy.service"
    if systemctl is-active --quiet "$SERVICE"; then
        STATUS="enabled"
    else
        STATUS="disabled"
    fi
    echo "Screen autorotation is currently $STATUS."
    OPTION=$(Choose "Enable" "Disable" "Cancel")
    case "$OPTION" in
        "Enable")
            systemctl start "$SERVICE"
            echo "Autorotation enabled."
            ;;
        "Disable")
            systemctl stop "$SERVICE"
            echo "Autorotation disabled."
            ;;
        "Cancel")
            echo "No changes made."
            ;;
    esac

# Toggle fcitx5 input method
[group('Niri')]
toggle-fcitx5:
    #!/usr/bin/bash
    source /usr/lib/ujust/ujust.sh
    SERVICE="fcitx5.service"
    if systemctl --user is-active --quiet "$SERVICE"; then
        STATUS="running"
    else
        STATUS="stopped"
    fi
    echo "fcitx5 is currently $STATUS."
    OPTION=$(Choose "Enable" "Disable" "Cancel")
    case "$OPTION" in
        "Enable")
            systemctl --user enable --now fcitx5.service
            echo "fcitx5 enabled."
            ;;
        "Disable")
            systemctl --user disable --now fcitx5.service
            echo "fcitx5 disabled."
            ;;
        "Cancel")
            echo "No changes made."
            ;;
    esac

# Update the DMS greeter
[group('Niri')]
update-greeter:
    #!/usr/bin/bash
    if ! command -v dms &>/dev/null; then
        echo "DMS is not installed on this image."
        exit 1
    fi
    echo "Updating DMS greeter..."
    sudo dms update-greeter
    echo "Done. Changes will take effect on next login."

# Toggle the holdfast welcome banner shown on login
[group('Niri')]
toggle-motd:
    #!/usr/bin/bash
    source /usr/lib/ujust/ujust.sh
    DISABLE_FLAG="${XDG_CONFIG_HOME:-${HOME}/.config}/holdfast/disable-motd"
    if [[ -f "$DISABLE_FLAG" ]]; then
        STATUS="disabled"
    else
        STATUS="enabled"
    fi
    echo "Welcome banner is currently $STATUS."
    OPTION=$(Choose "Enable" "Disable" "Cancel")
    case "$OPTION" in
        "Enable")
            rm -f "$DISABLE_FLAG"
            echo "Welcome banner enabled."
            ;;
        "Disable")
            mkdir -p "$(dirname "$DISABLE_FLAG")"
            touch "$DISABLE_FLAG"
            echo "Welcome banner disabled."
            ;;
        "Cancel")
            echo "No changes made."
            ;;
    esac

# Reinstall the niri variant Flatpaks
[group('Niri')]
reinstall-niri-flatpaks:
    #!/usr/bin/bash
    echo "Installing niri variant Flatpaks from preinstall list..."
    if [[ ! -f /etc/flatpak/preinstall.d/niri-apps.preinstall ]]; then
        echo "niri preinstall list not found — are you on the niri variant?"
        exit 1
    fi
    flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    while IFS= read -r line; do
        [[ "$line" =~ ^\[Flatpak\ Preinstall\ (.+)\]$ ]] || continue
        APP_ID="${BASH_REMATCH[1]}"
        echo "Installing $APP_ID..."
        flatpak install -y flathub "$APP_ID" || true
    done < /etc/flatpak/preinstall.d/niri-apps.preinstall
    echo "Done."
