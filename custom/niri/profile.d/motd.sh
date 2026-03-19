#!/bin/sh
# Show the holdfast welcome banner on interactive login shells.
# Only runs in interactive sessions (skips SSH, scripts, etc.).
case "$-" in
    *i*) /usr/local/bin/holdfast-motd ;;
esac
