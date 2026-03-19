#!/bin/sh
# fcitx5 input method framework environment variables.
# Sourced by login shells for GTK, Qt, SDL, GLFW, and XWayland input support.

export IMSETTINGS_MODULE=fcitx
export INPUT_METHOD=fcitx
export XMODIFIERS="@im=fcitx"
export GLFW_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export SDL_IM_MODULE=fcitx
# GTK_IM_MODULE is intentionally unset: modern GTK4 apps use the portal instead
export GTK_IM_MODULE=
