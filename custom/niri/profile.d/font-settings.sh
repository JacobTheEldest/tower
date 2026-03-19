#!/bin/sh
# FreeType font rendering properties.
# Disables stem darkening for CFF fonts, which produces crisper rendering
# on LCD displays at typical UI sizes.

export FREETYPE_PROPERTIES="cff:no-stem-darkening=0 autofitter:no-stem-darkening=0"
