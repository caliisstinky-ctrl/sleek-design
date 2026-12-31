# Sleek Installer — Sleek dark glass theme: Figma screen spec

Status: ready to insert into Figma later (no Figma calls made for this spec).
Applies to: Sleek Installer v3.4.0 (default theme, labeled **Sleek**) and as the
shared Sleek theme reference for Sleek Magisk. Always dark. Glass on true black.
All user-facing labels say **Sleek** — no other theme name appears in the UI.

## 1. Design tokens (exact)

| Token | Value | Use |
|---|---|---|
| `bg` | `#000000` | Page background, status bar, navigation bar, window background |
| `surface` | `#120A24` | Nested glass cells, bottom bar, secondary buttons, inputs, chips |
| `card` | `#1A0F2E` | Solid card reference color |
| `card-gradient` | `#1A0B26` → `#0D0618` (top-left → bottom-right) | Card and sheet fill |
| `pink` | `#FF6BCE` | Primary gradient start, fox inner ears, version chip text, switch track (on), queue badge |
| `violet` | `#A86BFF` | Primary gradient end, accent text, section eyebrows, icons, progress, checkboxes |
| `lavender` | `#E8B7FF` | Hairline strokes (at 18–25% alpha), fox muzzle, sheet handle |
| `text` | `#F5F0FF` | Primary text |
| `muted` | `#B8ADD1` | Secondary text, notes, hints |
| `ok` | `#34D399` | Success / safe states only |
| `warn` | `#FBBF24` | Warning states only |
| Primary button gradient | `#FF6BCE` → `#A86BFF`, left → right | Primary actions, selected bottom-bar item, selected theme preset |
| Card radius | `24` | All cards (Soft = 28, Extra round = 34 in Corners setting) |
| Button radius | pill (fully rounded) | All buttons, chips, choice values, search fields |
| Nested cell radius | `20` | Metadata cells, statistic cells, icon tiles |
| Sheet top radius | `28` | Bottom sheets (install sheet, menus, confirm sheets) |
| Bottom bar radius | `28` | Floating navigation bar |
| Page margin | `24` | Screen left/right padding |
| Card padding | `22` comfortable / `16` compact | Density setting |
| Card gap | `16` | Vertical space between cards |

Typography: sans-serif throughout. Screen title 26 bold, card title 16 bold,
body 13–15, notes 12, eyebrows 11 bold uppercase with 0.14 letter spacing in
violet. Line height 1.32. Text always wraps in full — never truncated, never
ellipsized, never abbreviated (see section 6).

## 2. Fox accent (original mark)

Geometric fox head, drawn in code (header, 52dp) and as the launcher icon:

- Two violet ears (`#A86BFF`) with smaller pink inner ears (`#FF6BCE`).
- Face split pink (left) to violet (right) as a diagonal gradient.
- Lavender muzzle triangle (`#E8B7FF`), dark nose and eyes (`#120A24`).
- Small off-white forehead diamond (`#F5F0FF`).
- Soft pink/violet radial glow behind the mark on black.
- Proportions (unit square): ears from y 0.06 to 0.42, face top edge y 0.36,
  chin at (0.50, 0.95), muzzle from y 0.63 to 0.92, eyes at x 0.36 / 0.64, y 0.50.

In Figma: build as one vector component `FoxMark` with the five fills above;
instances at 52 (header), 72 (install sheet icon tile fallback), 108 (icon).

## 3. Components

- **Header**: fox mark 52, title 26 bold `text`, subtitle 13 `muted` (wraps),
  version chip right: pill, `surface` fill, lavender hairline, pink 11 bold text.
- **Status strip**: full-width glass cell (radius 24), 13 `muted`, long-press copies.
- **Card**: gradient fill, radius 24, 1px lavender stroke at ~20% alpha, no shadow.
- **Primary button**: pill, pink→violet gradient, white bold 14, minimum height 52,
  label wraps to multiple lines if needed.
- **Secondary button**: pill, `surface` fill, lavender hairline, `text` bold 14.
- **Small button**: pill, 12 bold, minimum height 42, equal-width in rows.
- **Choice row**: label 15 `text` + optional 12 `muted` note left; value pill right
  (violet bold 12, `surface` fill, wraps, maximum width 170). Minimum height 66.
- **Toggle row**: label + note left; switch right — track pink when on,
  `#2A1650` when off; thumb white when on, `muted` when off. Minimum height 66.
- **Section eyebrow**: 11 bold uppercase violet, letter spacing 0.14, optional
  12 `muted` note under it.
- **Bottom bar**: floating, margins 16, `surface` at 95% alpha, radius 28,
  lavender hairline. Five items (Home, Queue, Apps, Settings, History) with
  glyph + 10pt label; selected item is a pink→violet pill with white glyph/label;
  queue count badge in pink.
- **Bottom sheet**: gradient fill, top radius 28, lavender handle pill 52×5,
  padding 24, dim behind at 62%.
- **Metadata cell**: `surface`, radius 20, minimum height 64, 10pt muted label
  over 14 bold value; value wraps in full.
- **Search field**: pill, `surface`, hint in `muted`, text in `text`.

## 4. Screens (frame 412 × 915 each)

1. **Home** — Header "Sleek Installer" / "Android packages, split packages, and
   bundles". Status strip. "Ready to install" card (violet sparkle, authorizer +
   queued count, three statistic cells: Queued / History / Permission, Shizuku
   note in full sentences). "Storage" card (free/total, progress bar in violet,
   device + authorizer + presentation summary). "Install a package" card with
   three pill buttons: "Find packages in Downloads" (secondary),
   "Browse packages — APK / APKS / APKM / XAPK" (primary), "Browse all files"
   (secondary). "Recent" card. Bottom bar, Home selected.
2. **Queue** — Header "Queue". Queue card with count sentence, "Pick packages"
   (primary), "Install all queued (N)" and "Clear queue" when applicable.
   One card per package: name + version title, file name, package name, size,
   target SDK, installed state, full SHA-256 (grouped in eights, wraps),
   offline risk line, part checkboxes with full file names, and a
   Details / Remove / Install button row (Install primary).
3. **Apps** — Header "Apps". "Installed apps" card: explanation, pill filter
   field, Filter (primary) / Show system row, Sort choice row, filter chips
   (All / User / System / Disabled / Ascending–Descending). App cards with icon,
   name, package, version, and Details / Extract / App info / Uninstall row.
4. **Settings — Authorizer** — Current-setup card (authorizer, presentation,
   theme name, profile and blacklist counts), pill settings search, sub-tab
   pills (Authorizer / Install options / Appearance / Safety / Profiles,
   selected = primary gradient). Authorizer card, install-flow toggles,
   presentation choice, authorization toggles, authorizer status card,
   default-installer card.
5. **Settings — Install options** — Privileged-flag toggles with flag names in
   full labels, install metadata choices, target-user and installer-package
   fields with save buttons, preset pills.
6. **Settings — Appearance** — "Appearance" card: Style eyebrow, note
   "Sleek dark glass is the default theme. Changes apply instantly everywhere.",
   UI style choice, "Theme presets" with two-per-row pill buttons (Sleek first
   and selected by default; Phantom Violet AMOLED and the other presets remain
   available), accent color / corners / density / font size choices,
   navigation and surface toggles. "Install dialog" card with sheet toggles.
7. **Settings — Safety** — Offline scan toggles, blacklist card with field and
   "Save blacklist" pill.
8. **Settings — Profiles** — Saved profile rows with Apply / Delete, backup and
   restore card, credits card.
9. **History** — "Install history (last 100)" card, Copy history / Clear history
   row, About card.
10. **Install sheet** (bottom sheet, 88% height) — Handle, app icon tile 72,
    app name 20 bold (wraps), package name 12 muted (wraps), overflow menu
    button, install-type line ("New install" / "Update x → y" / downgrade
    warning), optional file path and initiator lines, metadata grid (Version,
    Size, Minimum / target SDK, Processor architectures, Languages,
    Split packages / expansion files, Permissions, Installed version),
    safety score line + progress bar, warning banner when applicable,
    full permissions list, "Split packages and parts" with All / None / Smart
    pills and part checkboxes (full names wrap), smart-suggestion buttons,
    "Attach standalone expansion file (OBB)", Authorizer value pill, option
    toggle pills ("Allow downgrade", "Grant permissions", "Allow test-only
    app", "Delete source file"), details expander, per-app profile save,
    progress bar, phase line, result text (wraps in full, selectable), and the
    Cancel / Queue / Install action row (Install = primary gradient pill).
11. **Details sheet** — Eyebrow "Details • v3.4.0", app name, selectable full
    details text (package, size, SDK levels, signature comparison, signer and
    package SHA-256 in full, risk, inspector breakdown, parts, permissions),
    Manifest strings / Copy SHA-256 / Close row.
12. **Menu sheet / confirm sheet** — Title, full-width rows or body text,
    primary action pill + "Cancel — change nothing" secondary pill.

## 5. States

- Permission needed: amber dot + "Install permission needed" + primary
  "Allow install unknown apps (this app)" button.
- Installing: progress bar visible, phase line updates, Install disabled,
  Cancel becomes "Close"; success shows "Open <app>" and "Done" primary pills.
- Risk: green (safe) / amber (caution) / pink (high) — color plus words, never
  color alone.
- Disabled buttons keep the pill shape at reduced emphasis; labels stay readable.

## 6. Text rules

- No truncation or ellipsis anywhere: app names, package names, file names,
  hashes, permission lists, metadata values, settings values, and result text
  wrap in full.
- No abbreviations in labels: write "Grant permissions", "Minimum / target SDK",
  "Processor architectures", "Split packages and parts", "not applicable",
  "packages" / "parts" / "profiles" instead of "(s)" forms.
- Button labels are complete phrases without trailing ellipses.
- Technical names that are the actual feature name stay (APK, APKS, APKM, XAPK,
  SDK, SHA-256, OBB with "expansion file" spelled out alongside).

## 7. Behavior notes for implementation parity

- Sleek is the default theme for fresh installs and migrates once from the
  previous default on upgrade; a theme the user picks afterwards is kept.
- Accent color, corners, density, font size, glass on/off, floating bar, and
  bar labels settings all keep working on top of the Sleek theme; accent
  "Preset" means the exact tokens above.
- Other theme presets remain in the picker unchanged.
- Install functionality, authorizers, profiles, safety gates, and settings are
  unchanged by the theme.

## 8. Acceptance checklist

- [ ] Every screen background is `#000000`; no light surfaces anywhere.
- [ ] Cards use the `#1A0B26` → `#0D0618` gradient at radius 24.
- [ ] Primary actions and selected states use the `#FF6BCE` → `#A86BFF` pill.
- [ ] Fox mark present in header and launcher icon; no other mascot artwork.
- [ ] Theme preset is labeled "Sleek" and selected by default.
- [ ] Long app/package/file names and hashes wrap without ellipsis at 320dp width.
- [ ] Bottom bar never overlaps the last card (content bottom padding 136).

## 9. v3.4.1 simplification + behavior (Sleek)

Label is **Sleek** everywhere; no other theme name in UI or spec content.
Tokens unchanged: bg `#000000`, surface `#120A24`, card `#1A0F2E`
(gradient `#1A0B26` → `#0D0618`), pink `#FF6BCE`, violet `#A86BFF`,
lavender `#E8B7FF`, text `#F5F0FF`, muted `#B8ADD1`.

- Home is three cards only: Ready (state, authorizer, queue count, free
  storage, permission button when needed), Install a package (one primary
  Browse pill; Find in Downloads / Browse all files as a secondary row;
  patched-app note in plain words), Recent. No whole-card tap targets, no
  hidden long-press menus on Home.
- Install sheet metadata is four cells (Version / Size / Installed /
  Parts). Permissions show as count + sensitive count; full list lives in
  Details. Base split checkbox is locked on and labeled "base, required".
- Disabled buttons look disabled (muted `#241A3D` fill, muted text);
  pressed state dims. A button that cannot act never looks tappable.
- Every install outcome re-enables Install as "Retry install" / "Install
  again" and shows Done; failures show the mapped plain-language reason
  in the sheet (signature, missing split, downgrade, ABI, storage, parse).
- Signature mismatch (patched over original): Install tap opens guidance
  first — uninstall old copy (data deleted), then install; file is never
  modified/re-signed, splits preserved exactly. After uninstall, the sheet
  refreshes itself; no stale warning.
- Queue cards: name, package, size, installed state, signature warning,
  parts; SHA-256 and full risk text live in Details. Queue action reads
  "Review & install" when it opens the sheet.
- Menus scroll (max 68% height) so every row is reachable.
- Settings/choice changes keep scroll position.

## v3.5.0 re-Figma reorganize (Dec 30 2026)
Figma MCP Starter limit still hit — frames below are spec-ready to insert
(Home + Update Sheet, Poppins) when limit resets; code implements them now.
- Type: **Poppins Regular** everywhere (SemiBold for titles/buttons), bundled
  res/font/poppins_*.ttf, OFL in assets/Poppins-OFL.txt.
- Home: 20dp margins, 28 title, status strip Home-only, Ready card with
  Queued/History/Permission stat cells, Install card, Recent. Other tabs:
  no status clutter.
- Update flow is its own thing, not a usual install: kind = New / Update /
  Reinstall (same) / Downgrade by versionCode. Sheet banner
  "✦ Update • 3.4.4 (344) → 3.5.0 (350) • newer" + data-stays note,
  Version cell shows old → new, primary button reads Update/Reinstall/
  Downgrade, phase "updating…", success "✓ Updated …", queue button
  "Review & update". Same-version no longer mislabeled Update.

## v3.5.1 update-kind + dedupe (Dec 30 2026)
Figma MCP Starter limit re-checked Dec 30 (connector connected,
get_metadata on Sleek Design System still returns the limit error) —
frames remain spec-ready; code implements this section now.
- Kind logic: versionCode decides when codes differ; equal code falls
  back to semantic version-name compare (name-newer = Update,
  name-older = Downgrade label but Android-allowed, same/unparseable
  = Reinstall). Pure helper VersionCompare + 37 unit checks.
- Sheet hierarchy, top to bottom, each fact once: header (icon, name,
  package, ⋮) → ONE kind banner ("✦ Update • 1.2 → 1.3 • same version
  code (100)" / "✦ Reinstall • 3.5.1 (351) • already installed") →
  one 12pt muted data note → file name (not full URI) → metadata grid
  Version(new)/Size/Minimum-target SDK/Parts, nested radius 20 →
  safety → warning ONLY for signature/code-downgrade/high-risk (never
  same-version) → permissions count → splits → authorizer → options →
  details → actions. Phase line hidden until installing.
- Home: Ready subtitle = authorizer • free storage (queued count only
  in stat cell); one merged note under Install card.
- Queue: kind summary non-zero only; card = title, package • size •
  file, colored kind line, signature line, parts, actions.
- History: no Copy/Clear when empty. Settings Authorizer: no repeated
  explanation paragraph.
