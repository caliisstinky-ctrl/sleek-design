# Sleek Board + Launcher — Figma screen specs

Status: spec-first (Figma MCP rate-limited Dec 30, 2026). Build these frames
in the Sleek Design System file when the limit resets, screenshot, get
Cali's pick, then match code to frame. Visual style: Sleek dark glass.
All user-facing labels say **Sleek**.

## Tokens (exact)

| Token | Value | Use |
|---|---|---|
| bg | `#000000` | true-black background |
| surface | `#120A24` | panels behind cards |
| card | `#1A0F2E` | keycaps, glass cards |
| special | `#2E1A4D` | pressed key, shift/enter fill |
| pink | `#FF6BCE` | tiny accent only (active dot, sparkle, gradient start) |
| violet | `#A86BFF` | primary accent, gradient end, glow |
| lavender | `#E8B7FF` | secondary accent, sub-labels |
| text | `#F5F0FF` | primary text |
| muted | `#B8ADD1` | secondary text |

- Gradient (primary buttons, active states): pink `#FF6BCE` → violet `#A86BFF`, 135°.
- Glass card: card fill at 72–88% alpha, 1px violet stroke at 35% alpha, radius 24 (cards) / 16 (inputs) / pill (buttons) / 10 (keycaps, user-adjustable).
- Spacing 4/8/12/16/20/24. Touch targets ≥48dp (toolbar ≥44dp).
- Type: Inter/system — 13 caption, 16 body, 20 title, 28 hero. Key labels ~18sp, sub-labels 10sp lavender.
- Phantom Violet stays in the theme picker as the alternate; Sleek is default.

---

## SleekBoard frames

Direction (Cali, Dec 30): Gboard-style keyboard clone in Sleek coloring.
Original code and art only — feature-list inspiration from public Gboard
patch lists, no Google assets/code, no patch code.

### B1 · Keyboard — alpha (default)
Frame 412×~340 (Pixel-class, portrait).
- Suggestion strip 44dp: `✦` menu (opens hub panel) · 3 suggestion pills
  (glass, radius pill, center pill bold) · `🎤` voice · `⌄` hide.
- Rows: `qwertyuiop` / `asdfghjkl` (inset 4.5%) / `⇧ zxcvbnm ⌫`
  (shift/del 1.5×). Long-press sub-labels: numbers on top row, `@#$%&-+()`
  on home row, shown top-right in lavender 10sp.
- Bottom row: `?123` (1.6×) · `,` · `😀` emoji · space (4.2×, label
  "SleekBoard" muted, cursor-swipe) · `.` · `⏎` enter (1.6×, violet tint).
- Keycap: card fill, radius 10, gap 3dp, text `#F5F0FF`.
- Pressed state: special fill + violet halo; preview popup 52×52dp above
  key, radius 12, 28sp label. Preview must vanish on up/cancel/slide-off
  (fixed v0.17.1 — see lifecycle rules below).
- Key-press animation: Phantom Pop default (scale 1.08, 220ms, release
  settle); 19 styles in settings, animation never changes hit bounds.

### B2 · Keyboard — symbols / emoji / clipboard / hub
- Symbols: two pages (`?123`, `=\<`), Gboard-style arrangement, ABC return.
- Emoji panel: category row (recent/faces/hearts/animals/food/activity/
  symbols), favorites row, 8×4 grid, pager + ABC + del + enter bottom bar,
  emoji search in hub.
- Clipboard: card list (preview, age, pin), retention/count limits,
  sensitive clips never stored/previewed, edit row (all/copy/cut/paste).
- Hub panel: tabs for clips / emoji / snippets / tools / animations /
  settings shortcuts; search field row replaces strip while editing.

### B3 · Settings app
- Tabs (correlating, no mega-list): Typing · Appearance · Toolbar &
  clipboard · Editing & gestures · Voice · Root (off by default) ·
  Dev (off by default).
- Live keyboard preview pinned at top, reflects theme/toolbar instantly.
- Theme grid: card previews with effective colors; "Sleek ★" first,
  Phantom Violet retained in list.
- Every toggle wired or cut; fresh install = modifications off except
  the Gboard-style defaults below.

### Board feature matrix (public Gboard patch lists → SleekBoard)

Already in SleekBoard before v0.17.1: glide typing + trail, suggestions +
autocorrect + user dictionary, emoji panel/categories/favorites/search,
clipboard history/pins/retention, voice typing (system recognizer) +
punctuation/commands, long-press editing shortcuts (a/c/x/v/z), toolbar
editing buttons, snippets, incognito toggle, split + floating + one-hand,
cursor trackpad space-swipe, number row (opt-in), custom themes + frosted
glass + rounded panel, spacebar label/logo, backup/restore, undo/redo,
text case tools, kaomoji, numpad, per-app off switch, keypress vibration,
animation styles/palettes.

Added in v0.17.1:
- Gboard-style suggestion strip as default toolbar (menu · 3 pills ·
  voice · hide); one-button hub and pinned toolbar remain in settings,
  stored choices respected.
- Emoji key in bottom row (Gboard arrangement).
- Up-flick uppercase and swipe-down-to-dismiss default on.
- Sleek dark-glass default theme (tokens above).
- Stuck preview/highlight lifecycle fix (below).

Gated / not feasible honestly:
- AI writing tools, grammar checker, translate, OCR/scan text, GIF and
  sticker search, emoji kitchen: need cloud services/assets; SleekBoard
  has no INTERNET permission and stays that way unless Cali says so.
- Advanced voice typing (streaming, auto-punctuation model): system
  recognizer only; punctuation cleanup is local heuristics.
- Web clipboard / FTP server / LAN sync: possible later as opt-in module,
  off by default, needs its own security pass.
- Multilingual layouts beyond current 5 (QWERTY/QWERTZ/AZERTY/Dvorak/
  Colemak): add per-language dictionaries before claiming support.
- Simple calculator: small, can ride the hub tools tab next build.

### Pressed-state lifecycle rules (v0.17.1, keep forever)
1. Preview/highlight exist only while a pointer is down on that key.
2. `ACTION_UP`, `ACTION_CANCEL`, `ACTION_OUTSIDE`, final rollover
   `ACTION_UP`, glide-end returns, swipe-dismiss/hide, up-flick and
   swipe-delete all clear pressed + extra-pointer state and release
   animations, then full-invalidate.
3. Rollover: primary lifting first commits its tap; remaining finger
   commits on its final up — never dropped, never left highlighted.
4. Slide-off hides the preview (tap ownership stays with down key);
   sliding back shows it again.
5. Watchdog: pressed state with no touch for 5s force-clears (held
   backspace repeat exempt). Animation hard cap 5s even if a held flag
   leaks.
6. Window hide/show, rotation, and input-view finish/start clear
   transient state before redraw.
7. Partial-repaint dirty rect covers the preview popup (66dp above key).

---

## Sleek Launcher frames

Direction: dark glass, grid-glass + text A–Z concepts Cali liked,
long-press home menu, per-element customization. Original implementation.

### L1 · Home
Frame 412×915.
- True-black / wallpaper-visible background, optional animated gradient.
- Clock/date hero (28sp, text token), glass widget-stack strip (card,
  radius 24).
- Favorites: grid-glass mode (icon tiles, card fill 72% alpha, violet
  stroke) or text A–Z list mode — user picks, both first-class.
- Bottom: Apps pill (gradient border), gesture hints off by default.
- Long-press home: glass menu (customize, widgets, wallpapers, settings,
  split/stop/uninstall on app long-press).

### L2 · Drawer
- Search pill at top (glass, radius pill), category filter chips
  (Frequent/Recent/All + folders), A–Z scrubber rail right edge
  (lavender letters, pink active letter).
- Grid or text list matching home mode; long-press: folder, add to home,
  app info, uninstall.
- Gesture drawing overlay (toggle): draw letter/shape → mapped app,
  custom gesture assign/recognize.

### L3 · Settings
- Tabs: Layout · Look · Sounds · Chill · Wallpapers · About.
- Sleek theme default (tokens above), Phantom Violet alternate,
  Monet/user color choice kept.
- Presets Minimal/Chill/Grid/Text-only; presets never lock settings.
- Every control wired; modifications off on fresh install.

---

## Figma build order (when MCP limit resets)
1. Tokens + components page: add Sleek keycap, suggestion pill, glass
   card, gradient button components.
2. Frames B1, B2 (4 states), B3, L1, L2, L3 at sizes above.
3. Screenshot each, send Cali, wait for pick before code changes
   beyond v0.17.1.
4. Rename pass: every user-facing label reads Sleek; visual style
   unchanged.
