# Holdfast Mark — Implementation Plan

Design and lock the canonical Mark (logo) for the Holdfast bootc image, plus the standard export set. Sigil is locked in this phase. Implementation is the next agent's job.

---

## Goal

Produce the canonical Mark artwork and the standard export set declared in `BRANDING.md`. Lock the sigil (owl). Update `BRANDING.md` status table to reflect the lock. Downstream branding issues (#21 Plymouth, #22 os-release, #23 wallpapers, #24 OCI metadata) consume the assets produced here; their own work is out of scope for this plan.

---

## Context (carry-over from prior sessions)

- `BRANDING.md` and `branding/palette.html` are committed on top of the `initial-branding*` WIP at `docs: add design language reference (palette, sigil, stylization)`. They lock name meaning, setting, palette (six hex values), two-track stylization (Mark = flat geometric; Atmosphere = painterly Ghibli), and asset→track assignment.
- Status table flags sigil as a working concept — this phase finalizes it.
- `initial-branding` bookmark is still pointing at the parent WIP commit (a `build.yml` artifacthub profile image change). See **Pre-push housekeeping** below.

---

## Locked decisions entering this phase

| Decision | Value | Source |
|---|---|---|
| Name meaning | Small castle / stronghold | `BRANDING.md` |
| Subject | Small stone tower-keep (single fortified tower; pele-tower / Bergfried / Norman keep archetype) | `BRANDING.md` |
| Setting | Overgrown forest, resolute & self-sufficient, single lit window, wisp of chimney smoke, no surrounding village | `BRANDING.md` |
| Sigil | **Owl** (locked at start of this phase) | this plan |
| Style — Mark | Flat geometric, limited palette, no gradients; Olly Moss / WPA national-park / Anderson Design Group vocabulary | `BRANDING.md` |
| Style — Atmosphere | Painterly; Studio Ghibli / Kazuo Oga; soft-edged, lush | `BRANDING.md` (for reference; no Atmosphere work in this phase) |
| Palette | Forest `#1f3d2c`, Brass `#c9a44a`, Earth `#6b4423`, Ink `#14110d`, Parchment `#f4ead6`, Accent `#cc5500` | `BRANDING.md` |
| Wordmark | Mark + "Holdfast" text in a system font; font choice deferred per `BRANDING.md` "Typography: Not specified" | this plan |
| Deliverable set | Standard (master + mark + wordmark + monochrome + favicon + og-image) | this plan |

---

## Process

1. **Concepts** — `jj new -m "feat(branding): add first-pass Mark concepts"`. Generate three AI concept PNGs into `branding/concepts/`:
   - **A (canonical):** roundel + brass ring + tower + owl perched
   - **B (free-standing):** tower + owl perched, no roundel, parchment bg, tree-line base
   - **C (shield):** heater-shield framing + banner + tower + owl
   Use the prompts in the **Prompts** section below. All concepts use the locked palette, flat geometric, no gradients, no text in the artwork.
2. **Selection** — user reviews the three concepts in the IDE/browser, picks a direction, and gives feedback. "Reject all, re-roll" is allowed.
3. **Refinement** — hand-author the master SVG (`branding/logo.svg`) by hand. AI image is reference only; do not auto-trace. The four SVGs (`logo.svg`, `logo-mark.svg`, `logo-wordmark.svg`, `logo-monochrome.svg`) live in one commit.
4. **Exports** — generate `favicon.ico` (16/32/48 multi-resolution), `favicon-180.png`, and `og-image.png` (1200×630) from the master SVG. Use `rsvg-convert` (Fedora) or `inkscape --export-type=png`. For `og-image`, use the composited approach (Atmosphere background + flat mark), not a single generated image, to guarantee the mark matches.
5. **Validation** — see the **Validation** section.
6. **Lock** — update `BRANDING.md` status table: sigil `Working concept` → `Locked: owl`, logo `Not started` → `Locked`. One docs commit.

---

## Deliverables

All files in `branding/`:

| File | Purpose | Notes |
|---|---|---|
| `concepts/A.png` `B.png` `C.png` | First-pass AI concepts | Transient; can be removed after lock or kept as design record |
| `logo.svg` | Master artwork | Single canonical SVG; viewBox-driven so it scales to any size |
| `logo-mark.svg` | Mark only (no wordmark text) | Source for favicon, GHCR avatar, Plymouth, og:image composite |
| `logo-wordmark.svg` | Mark + "Holdfast" text | Uses a system font (e.g. `system-ui`, `Cantarell`, `serif`); font choice deferred |
| `logo-monochrome.svg` | Forest-only fallback | Uses `--hf-forest` only; for use over busy backgrounds |
| `favicon.ico` | Multi-resolution favicon | 16, 32, 48 px |
| `favicon-180.png` | Apple touch icon | 180×180 |
| `og-image.png` | Social preview | 1200×630; Atmosphere background + flat mark composited |
| `BRANDING.md` (updated) | Status table reflects the lock | Sigil "Locked: owl", logo "Locked" |

**Not in this phase:** `fastfetch.txt` (ASCII), Plymouth theme script, wallpapers, OCI `build.yml` change. These belong to issues #21, #22, #23, #24 respectively. The prompts for the deferred artifacts are included in this plan as a reference appendix; the assets themselves are produced in their own phases.

---

## Prompts

All prompts below are model-agnostic. They are written to copy-paste into any major image-gen tool with minor adjustments per **Model compatibility notes** at the end.

### Shared palette spec (include in every prompt)

```
PALETTE — use only these six colors, no others:
- Forest green: #1f3d2c  (primary)
- Brass:        #c9a44a  (metal / line)
- Earth brown:  #6b4423  (tertiary)
- Ink:          #14110d  (shadow anchor)
- Parchment:    #f4ead6  (light anchor)
- Accent:       #cc5500  (single live signal, at most one per view)
```

### Shared negative prompt (include in every prompt)

```
AVOID: photorealistic, painterly watercolor, gradients, 3D rendering, drop shadows, pixel art, halftone, pure black #000, pure white #fff, sage green, emerald green, neon, multi-tower castles, grand castles with curtain walls, manicured castle grounds, surrounding village.
```

### Concept A — roundel + perched owl (canonical)

```
SUBJECT: A single small stone tower-keep (square crenellated Norman/pele-tower style, 3-4 stories) with an owl perched on top.

PALETTE: [insert shared palette spec]

COMPOSITION:
- Square canvas (1:1). A forest green (#1f3d2c) roundel takes up 70% of the canvas, centered.
- Thin brass (#c9a44a) outer ring (~3% of roundel diameter) frames the roundel.
- Inside the roundel (forest green field), a small stone tower silhouette in parchment (#f4ead6) with earth (#6b4423) shading on the right side, occupying the lower 50% of the roundel.
- Tower details: crenellated top, 2-3 narrow arrow-slit windows, a single small dark (ink #14110d) window.
- Atop the tower, an owl in brass (#c9a44a) linework with earth (#6b4423) detail fills, front-facing symmetric pose, wings folded. Owl takes up 30% of roundel height.
- Outside the roundel: parchment (#f4ead6) field.

STYLE: Flat geometric, no gradients, no textures. WPA national-park poster vocabulary / Olly Moss / Anderson Design Group feel. Clean vector lines, hard edges, limited palette. No text.

NEGATIVE: [insert shared negative prompt]
```

### Concept B — free-standing keep + perched owl

```
SUBJECT: A single small stone tower-keep with an owl perched on top, set against a stylized tree-line base.

PALETTE: [insert shared palette spec]

COMPOSITION:
- Square canvas (1:1). Free-standing composition on a parchment (#f4ead6) background.
- Center: a single stone tower silhouette in forest green (#1f3d2c), occupying the middle 40% of canvas height.
- Tower has brass (#c9a44a) linework outlining the crenellations, earth (#6b4423) shading on the right side.
- Tower details: 3-4 stories, crenellated top, 2 narrow arrow-slit windows in ink (#14110d), one slightly larger lit window in parchment (#f4ead6) with a faint brass glow.
- Atop the tower, an owl in brass (#c9a44a) linework with earth (#6b4423) detail fills, front-facing symmetric pose, wings folded. Owl takes up 15% of canvas height.
- Below the tower base, a stylized tree-line silhouette in forest green and earth (#6b4423), suggesting overgrown forest. About 20% of canvas height.
- One small accent (#cc5500) detail: a wisp of smoke from the chimney or a single leaf in the tree-line.

STYLE: Flat geometric, no gradients, no textures. WPA / Olly Moss vocabulary. Clean vector lines, hard edges, limited palette. No text. No roundel.

NEGATIVE: [insert shared negative prompt]
```

### Concept C — shield / banner framing

```
SUBJECT: A small stone tower-keep with an owl, framed inside a heater shield with a banner.

PALETTE: [insert shared palette spec]

COMPOSITION:
- Square canvas (1:1). A forest green (#1f3d2c) heater shield with a brass (#c9a44a) border (~4% of shield width) takes up 60% of the canvas, centered.
- Above the shield, a brass (#c9a44a) banner ribbon with earth (#6b4423) shadowing, blank (no text).
- Inside the shield, a parchment (#f4ead6) field. On this field, a small stone tower silhouette in forest green (#1f3d2c) with earth (#6b4423) shading, crenellated top in brass.
- Tower details: 3 stories, 2 narrow windows in ink.
- Atop the tower, an owl in brass (#c9a44a) linework with earth (#6b4423) detail fills, front-facing symmetric pose. Owl takes up 25% of shield height.
- One small accent (#cc5500) detail: a brass rivet or a small charge in the lower part of the shield.

STYLE: Flat geometric, no gradients, no textures. Heraldic / WPA poster vocabulary. Clean vector lines, hard edges, limited palette. No text in the shield or banner (text is a separate wordmark concern).

NEGATIVE: [insert shared negative prompt]. Plus: do not add any text to the shield or banner.
```

### og:image.png — Atmosphere background (composited with the mark)

`og-image.png` is the social preview, 1200×630. The Mark is **composited on top of an AI-generated Atmosphere background** (do not generate the mark in-image — the mark SVG is the source of truth and must match exactly).

Generate the background only, then composite:

```bash
# After logo-mark.svg is locked:
rsvg-convert -w 1200 -h 630 -b "#1f3d2c" branding/og-bg.png branding/og-bg.png
# Or use Inkscape to place logo-mark.svg centered-left over the bg
inkscape branding/og-bg-staging.svg --export-type=png --export-filename=branding/og-image.png -w 1200 -h 630
```

Background prompt:

```
SUBJECT: A painterly forest background for a social preview card, with a small stone keep barely visible mid-frame. (The flat mark will be composited on top — do not include the mark, owl, or any text in this image.)

PALETTE: [insert shared palette spec]

COMPOSITION:
- 1200x630 widescreen.
- Foreground: a soft, atmospheric forest at golden hour. Forest green (#1f3d2c) dominant, earth (#6b4423) in tree trunks and underbrush, parchment (#f4ead6) sky in the upper third with a slight brass (#c9a44a) glow at the horizon.
- Mid-ground: a small stone keep silhouette in earth (#6b4423) with brass (#c9a44a) crenellation details, just barely visible through trees. A single lit window in parchment (#f4ead6) with a faint brass glow.
- Atmospheric depth: foreground trees frame the keep, background dissolves into a soft parchment mist.
- One small accent (#cc5500) detail: a wisp of chimney smoke or a single autumn leaf in the foreground.
- Leave the right 30-40% of the canvas relatively open and uncluttered (the mark + wordmark will be composited there).

STYLE: Painterly, soft-edged, hand-painted feel (Studio Ghibli / Kazuo Oga vocabulary). NOT flat geometric — this is the Atmosphere track.

NEGATIVE: [insert shared negative prompt]. Plus: do not include any text, do not include the owl, do not include the full mark (only the keep silhouette as background detail).
```

### Wallpaper — Atmosphere track, light (deferred to #23; included for reference)

```
SUBJECT: A small stone keep deep in an overgrown forest, daytime / golden hour. (The keep silhouette must be the same single square crenellated tower used in the Mark. The owl is part of the Mark and is not painted here.)

PALETTE: [insert shared palette spec]

COMPOSITION:
- Widescreen 16:9 or 16:10, depending on the target resolution (2560x1440 default for GNOME; check the actual wallpaper slot).
- Foreground: lush forest undergrowth, forest green (#1f3d2c) and earth (#6b4423) dominant.
- Mid-ground: a small stone keep occupying ~20% of frame width, set against a small clearing. A wisp of chimney smoke in earth (#6b4423), a single lit window in parchment (#f4ead6).
- Background: distant mountains or dense forest, in misty forest green and brass (#c9a44a) for the horizon.
- Sky: parchment (#f4ead6) with brass (#c9a44a) at the horizon (golden hour).
- No people, no village, no manicured grounds. Solitude is the point.

STYLE: Painterly, hand-painted, Studio Ghibli / Kazuo Oga vocabulary. Soft edges, atmospheric, lush. NOT flat geometric.

NEGATIVE: [insert shared negative prompt]. Plus: do not include any text, do not include the owl, do not include the Mark roundel or shield (keep alone is the focus).
```

### Wallpaper — Atmosphere track, dark (deferred to #23; included for reference)

```
SUBJECT: A small stone keep deep in an overgrown forest, dusk or night, lit from within. (Same keep as the light variant.)

PALETTE: [insert shared palette spec]

COMPOSITION:
- Widescreen 16:9 or 16:10.
- Foreground: dark forest, forest green (#1f3d2c) dominant, almost ink (#14110d) in shadows.
- Mid-ground: the same stone keep from the light variant, occupying ~20% of frame width. Single lit window glowing parchment (#f4ead6) with a faint brass (#c9a44a) halo. A faint wisp of smoke. The keep's stone is suggested in earth (#6b4423) and forest green shadows.
- Background: dark forest, brass (#c9a44a) stars or a parchment moon in the sky.
- One small accent (#cc5500) detail: a torch flame on a parapet or a hearth glow visible through the window.

STYLE: Painterly, hand-painted, Studio Ghibli / Kazuo Oga vocabulary, darker palette than the light variant. Soft edges, atmospheric. NOT flat geometric.

NEGATIVE: [insert shared negative prompt]. Plus: do not include any text, do not include the owl. Avoid neon, sci-fi glow, harsh artificial light.
```

### Plymouth frames — TBD (deferred to #21)

Plymouth animation concept is not yet chosen. Candidate concepts: portcullis lowering, banner unfurl, torches lighting along a parapet, owl turning its head, sigil animating in. Frames will be **derived from the locked Mark** (SVG manipulation / in-between frames), not re-generated. No image-gen prompt is required for this phase. The agent working on #21 will add prompts here once the animation concept is selected.

### ASCII fastfetch — N/A (deferred to #22)

ASCII art is a typography exercise, hand-typed using box-drawing characters, not AI-generated. The agent working on #22 will hand-author `branding/fastfetch.txt` based on the locked Mark. No prompt.

### Model compatibility notes

The prompts above are written to be model-agnostic. Per-tool adjustments:

- **Midjourney:** append `--ar 1:1` (concepts) or `--ar 1200:630` (og:bg). Add `--no [shared negatives]` at the end. Hex codes are often ignored; replace with color names ("deep forest green", "brass gold", "warm parchment cream", "burnt orange", "ink black", "earth brown") if the model refuses them.
- **DALL-E / GPT-4o image:** use the natural-language version verbatim. Hex codes may be ignored. Style keywords ("WPA poster", "flat geometric") are the most reliable lever.
- **Flux / Stable Diffusion:** put the negative prompt in the negative_prompt field. Add a ControlNet reference image (an Anderson Design Group poster or a WPA national-park poster) for shape-locking. Set steps ≥ 30, CFG 7-9, sampler DPM++ 2M Karras.
- **Ideogram:** good with text (skip for concepts; the og:image bg should be text-free). Decent with flat geometric.
- **If a model struggles with flat-geometric vocabulary:** lead with "WPA national park poster" or "Anderson Design Group style" — these references carry the look more reliably than abstract style keywords.
- **Reference image anchors:** for any model, attaching a 1-2 reference images of WPA national park posters or Olly Moss / Firewatch key art dramatically improves consistency.

---

## Validation

Before merging the work:

- **16 px legibility** — render `logo-mark.svg` at 16×16 in a browser and visually confirm the tower silhouette and owl are both readable when squinting. If not, simplify the mark.
- **Both backgrounds** — render the mark on `--hf-parchment` and on `--hf-ink` (use `branding/palette.html` as a staging backdrop). Confirm the mark reads on both.
- **Monochrome** — render `logo-monochrome.svg` and confirm it is readable as a single-color mark.
- **Palette hex audit:**
  ```bash
  # Should return only the six BRANDING.md hexes (or "currentColor"/"none"/"transparent" for SVG semantics)
  grep -hoE '#[0-9a-fA-F]{6}' branding/logo*.svg | sort -u
  ```
- **No gradients / no raster refs:**
  ```bash
  # Should be empty
  grep -E 'linearGradient|radialGradient|<image|xlink:href|data:image' branding/logo*.svg
  ```
- **Export dimensions:**
  ```bash
  file branding/favicon.ico branding/favicon-180.png branding/og-image.png
  # favicon.ico should report "16x16, 32x32, 48x48"; favicon-180.png should be 180x180; og-image.png should be 1200x630.
  ```
- **Status table** — `BRANDING.md` status table reflects: sigil "Locked: owl", logo "Locked".

---

## Atomic commit structure

Per the repo's `jj`-based atomic-commits discipline. Four commits; the implementation agent may collapse 2 and 3 if the export work is trivial. Each commit uses a Conventional Commits message.

1. `feat(branding): add first-pass Mark concepts` — three AI concept PNGs in `branding/concepts/`.
2. `feat(branding): add canonical Mark and variants` — `logo.svg`, `logo-mark.svg`, `logo-wordmark.svg`, `logo-monochrome.svg`.
3. `feat(branding): add Mark raster exports` — `favicon.ico`, `favicon-180.png`, `og-image.png` (and the `og-bg.png` Atmosphere background).
4. `docs(branding): lock sigil and logo status` — `BRANDING.md` status table update only.

The plan deliberately does **not** include: `fastfetch.txt`, Plymouth theme files, wallpaper files, or `build.yml` changes for OCI metadata. Those are in their own phases.

---

## Out of scope (deferred to other phases)

- **#21 Plymouth theme script and frame set** — uses the artwork from this phase; animation concept TBD.
- **#22 `/etc/os-release` + fastfetch ASCII + ujust branding** — ASCII version is hand-typed typography work, not image-gen.
- **#23 wallpapers (Atmosphere track, light + dark)** — prompts included in this plan for reference; actuals produced when #23 is picked up.
- **#24 OCI metadata** — `IMAGE_LOGO_URL` will reference `branding/logo-mark.svg` (or a hosted PNG/ICO equivalent). The actual `build.yml` change happens with #24.
- **Variant naming (Watchtower / Keep / Bastion)** — brainstormed in prior session, not committed.
- **Motto** — optional, not committed.
- **Typography font selection** — deferred per `BRANDING.md`. Wordmark uses a system font fallback for now.
- **GRUB background** — crop of a wallpaper; depends on #23.

---

## Pre-push housekeeping (not blocking this phase, blocking any push)

1. `jj` is not on `PATH` in the current environment. The implementation agent must install it or invoke it from a shell where it is available (e.g. `/home/linuxbrew/.linuxbrew/bin/jj` if Homebrew-installed).
2. The `initial-branding` bookmark is currently pointing at the parent WIP commit (`wip: chore: set artifacthub profile image.` — a `build.yml` artifacthub profile image change), **not** at the new docs commit (`docs: add design language reference...`). Before any push, the implementation agent must either:
   - `jj bookmark move initial-branding --to @` if treating the `build.yml` change as part of the same effort (cleaner: split it out into its own commit first), or
   - split the WIP into its own commit so the branding chain stands alone.

---

## Risks and open issues

- **AI concept quality variance** — if all three concepts come back weak, re-roll with the reference image anchors in the model compatibility notes. If two re-rolls both fail, fall back to the "Hybrid" path (user redraws the chosen direction as clean vector).
- **SVG hand-authoring effort** — the keep silhouette and owl pose need to be hand-authored for clean output. Expect iteration on proportions; budget 2-3 rounds of feedback.
- **Wordmark font fallback** — system-font rendering varies across user systems. If the wordmark looks wrong on common Fedora/GNOME defaults, switch to a webfont or include a font in the repo. Deferred to a later phase unless a concrete failure surfaces.
- **`og-bg.png` Atmosphere style** — the og:image background uses the Atmosphere track, which `BRANDING.md` reserves for wallpapers. This is a slight scope expansion; the og:image is a single hero image, not a wallpaper set, and it lives in the same Mark phase because the Mark must be composited on it. The implementation agent should keep the bg restrained (no full landscape, just a forest texture with a hint of the keep) to avoid pulling Atmosphere work into this phase.

---

## Next step

The implementation agent (in a new session) should:

1. Verify `jj` is on `PATH` (or install/invoke via full path).
2. Resolve the `initial-branding` bookmark situation (see **Pre-push housekeeping**).
3. `jj new -m "feat(branding): add first-pass Mark concepts"`.
4. Generate the three concept PNGs into `branding/concepts/` using the prompts above.
5. Open the PNGs in the IDE (or `xdg-open branding/concepts/*.png`) and present to the user for selection.
6. Iterate on the chosen direction; produce the master SVG and exports per the process above.
7. Update `BRANDING.md` status table.
8. Confirm with the user before any push.
