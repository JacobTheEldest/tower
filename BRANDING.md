# Holdfast — Design Language

Brand identity and visual system for the Holdfast bootc image. Locked decisions here are the source of truth for assets shipped via issues [#21](https://github.com/JacobTheEldest/holdfast/issues/21) (Plymouth), [#22](https://github.com/JacobTheEldest/holdfast/issues/22) (`/etc/os-release`), [#23](https://github.com/JacobTheEldest/holdfast/issues/23) (wallpapers), and [#24](https://github.com/JacobTheEldest/holdfast/issues/24) (OCI metadata).

---

## Name & meaning

"Holdfast" is used in its medieval English sense: **a small castle, fort, or stronghold** (cf. ASOIAF's "holdfasts" as minor fortifications). The sense maps directly onto the bootc immutable-image ethos — a system that grips firmly and doesn't let go.

Adjacent meanings — woodworking clamp, kelp anchor, sailor "HOLD FAST" tattoo — all share the same "grips firmly" connotation and are acceptable as secondary readings, but the **primary visual identity is the stronghold sense**.

---

## Visual concept

A small stone tower-keep — single fortified tower; pele-tower / Scottish tower-house / Bergfried archetype, **not** a grand multi-tower castle — set in overgrown forest.

- Period feel: small / early medieval; not strictly locked to a century
- Vibe: resolute, self-sufficient, isolated; ivy and moss creep on the stone; a wisp of chimney smoke from a single lit window
- **Solitude is the point.** No surrounding village, no manicured grounds.

**Sigil:** owl perched on the tower. Front-facing symmetric pose for favicon-scale legibility; wisdom + vigilance for thematic fit. The owl is currently a working concept and will be finalized at logo design.

---

## Color palette (locked)

> Visual preview: [`branding/palette.html`](branding/palette.html) — open in a browser to see swatches, code exports, and in-use demos.

The palette is the single most load-bearing decision in the design language — it unifies every asset across both stylization tracks. Every brand surface must draw from these six hex values.

| Role | Hex | RGB | Used for |
|---|---|---|---|
| **Forest green** (primary) | `#1f3d2c` | 31, 61, 44 | Logo fill, banner, terminal prompt highlight |
| **Brass** (metal / accent) | `#c9a44a` | 201, 164, 74 | Logo outlines, owl detail, sigil, hover states |
| **Earth brown** (tertiary) | `#6b4423` | 107, 68, 35 | Stone shadow, wood, secondary type |
| **Ink** (shadow anchor) | `#14110d` | 20, 17, 13 | Logo outlines on light bg, dark-mode bg, body text |
| **Parchment** (light anchor) | `#f4ead6` | 244, 234, 214 | Light-mode bg, terminal text on dark |
| **Accent** (live signal) | `#cc5500` | 204, 85, 0 | Boot progress, links, hover, "active" states |

### CSS custom properties

```css
:root {
  --hf-forest:    #1f3d2c;
  --hf-brass:     #c9a44a;
  --hf-earth:     #6b4423;
  --hf-ink:       #14110d;
  --hf-parchment: #f4ead6;
  --hf-accent:    #cc5500;
}
```

### Shell-friendly (Plymouth, GRUB, build scripts)

```sh
HF_FOREST="#1f3d2c"
HF_BRASS="#c9a44a"
HF_EARTH="#6b4423"
HF_INK="#14110d"
HF_PARCHMENT="#f4ead6"
HF_ACCENT="#cc5500"
```

### Palette rules

- **Avoid pure `#000000` and pure `#ffffff`.** They read as digital/sterile against the palette's warmth. Substitute `--hf-ink` and `--hf-parchment`.
- **Forest green is identity-defining.** Do not drift toward sage / lighter greens (Everforest's `#a7c080` was rejected — too pastel, not enough "deep wood") or toward emerald / pure dark green (`#003300`-ish — too synthetic).
- **The accent is for live state signals.** Use sparingly — at most one accent per view. Not for decoration.

---

## Stylization — two tracks

The brand uses two distinct stylization vocabularies, intentionally separated by asset type:

| Track | Style | Reference artists | Use for |
|---|---|---|---|
| **Mark** | Flat geometric; limited palette; no gradients | Olly Moss; WPA national-park posters; Anderson Design Group | Logo, favicon, Plymouth animation, og:image |
| **Atmosphere** | Painterly; soft-edged; lush; hand-drawn feel | Kazuo Oga; Studio Ghibli backgrounds; *Princess Mononoke* forest art | Wallpapers (light + dark), GRUB background, README hero |

The two tracks are **unified by**:

1. **The locked palette.** Exact hex values across both — if the atmospheric art drifts from these hexes, the brand fragments.
2. **Shared subject.** The Mark's keep must be recognizably the same building depicted in the Atmosphere paintings (same tower type, same proportions, same owl pose).
3. **Sequence.** Design the Mark first. It defines canonical shapes; atmospheric art is then generated using the Mark as a style-locked reference.

---

## Asset → track assignment

| Asset | Track | Notes |
|---|---|---|
| Favicon / GHCR avatar | Mark | Single artwork, reused everywhere |
| og:image / README hero | Mark on Atmosphere | Painterly background, flat Mark composited |
| Plymouth boot splash ([#21](https://github.com/JacobTheEldest/holdfast/issues/21)) | Mark | Animates cleanly (banner unfurl, tower fade-in) |
| GNOME wallpaper, light ([#23](https://github.com/JacobTheEldest/holdfast/issues/23)) | Atmosphere | Day / golden hour; keep visible mid-forest |
| GNOME wallpaper, dark ([#23](https://github.com/JacobTheEldest/holdfast/issues/23)) | Atmosphere | Dusk or night; same keep, lit windows |
| COSMIC wallpaper ([#23](https://github.com/JacobTheEldest/holdfast/issues/23)) | Atmosphere | Same files as GNOME; COSMIC reads standard XDG paths |
| GRUB background | Atmosphere | Crop of one wallpaper |
| `fastfetch` banner ([#22](https://github.com/JacobTheEldest/holdfast/issues/22)) | Mark (ASCII) | ASCII rendering of the flat Mark |
| OCI logo URL ([#24](https://github.com/JacobTheEldest/holdfast/issues/24)) | Mark | Same Mark, hosted from this repo |
| `ujust` output styling | Palette only | Use accent + forest for highlights |

---

## Do / don't

**Do:**

- Re-use the flat Mark as a style reference when prompting image-gen for atmospheric art
- Constrain any generated output to the six palette hexes
- Keep one tower silhouette and one owl pose canonical across every asset
- Treat the accent as scarce — its job is to draw the eye to one thing at a time

**Don't:**

- Mix the two stylizations within a single asset (painterly logo, flat wallpaper, etc.)
- Drift the forest green toward sage, pastel, emerald, or pure dark green
- Use pure `#000` or `#fff`
- Add accent color decoratively
- Substitute the sigil (owl) without updating this document first

---

## Status

| Decision | Status |
|---|---|
| Name meaning (stronghold / keep) | Locked |
| Setting (small keep + overgrown forest, resolute & self-sufficient) | Locked |
| Sigil (owl perched on tower) | Working concept; finalize at logo design |
| Period feel | Loose: small / early-medieval; not strictly locked |
| Palette (6 hexes + roles) | **Locked** |
| Stylization split (Mark + Atmosphere) | Locked |
| Logo design | Not started |
| Wallpapers | Not started |
| Plymouth animation | Not started |
| Typography | Not specified — defer to GNOME / system defaults until a need surfaces |
| Motto | Not committed |
| Variant naming (Watchtower / Keep / Bastion) | Brainstormed only |

---

## Related issues

- [#21](https://github.com/JacobTheEldest/holdfast/issues/21) — custom Plymouth boot splash theme
- [#22](https://github.com/JacobTheEldest/holdfast/issues/22) — customize `/etc/os-release` for Holdfast identity
- [#23](https://github.com/JacobTheEldest/holdfast/issues/23) — custom default wallpapers (GNOME + COSMIC)
- [#24](https://github.com/JacobTheEldest/holdfast/issues/24) — update OCI image metadata and logo
