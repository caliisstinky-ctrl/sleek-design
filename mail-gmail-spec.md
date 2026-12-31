# Sleek Mail — Gmail-style cleaner redesign spec (v0.4.2)

Figma MCP is Starter rate-limited, so this spec + `mail-gmail-mock.png` (labeled MOCK)
stand in for the Figma frames. Cali's direction: mostly cleaner Gmail, Sleek dark
glass coloring, user-facing label is **Sleek** only (no other theme name in the UI).
Original code, Gmail interaction patterns only — no Gmail assets/branding copied.

## Tokens (Sleek, default theme)

| Token | Value |
|---|---|
| bg | `#000000` (true black AMOLED) |
| surface | `#120A24` |
| card | `#1A0F2E`, gradient `#1A0B26 → #0D0618` |
| pink (tiny accent) | `#FF6BCE` |
| violet | `#A86BFF` |
| lavender | `#E8B7FF` |
| text | `#F5F0FF` |
| muted | `#B8ADD1` |
| radius | 24px cards/sheets, pill buttons/FAB/search |
| type | system-ui, clean hierarchy: 22 subject / 16 sender / 14 snippet / 12 meta |
| touch | ≥48px targets, 16px inputs (no iOS zoom) |

Other themes stay in the picker (Phantom Violet, Gmail Dark, Dracula, Nord,
Catppuccin, Tokyo Night, Proton) — Sleek is the default and the only name on login.

## Screens

### 1. Login
Centered card (max 420px, radius 24, card gradient, 1px violet border), gradient
envelope mark, "Sleek Mail", primary `user@example.com` prefilled, password,
full-width pill Log in (pink→violet gradient). Error line under button. No petals,
no mascot — cleaner.

### 2. Inbox (home)
- **Top bar**: hamburger · search pill ("Search mail", surface fill, pill, grows) ·
  refresh icon · account avatar (initial, gradient ring; tap = account menu).
- **Message rows** (Gmail anatomy): 40px gradient initial avatar · sender (bold if
  unread, regular if read) + time right (today = time, older = "Dec 28") ·
  subject line · snippet/meta line in muted · star toggle right · unread = lavender
  tint wash + pink dot. **No truncation**: sender/subject wrap, never ellipsis.
- Density setting changes row padding (Comfortable/Cozy/Compact).
- **Swipe** a row (touch): left = configured action (Trash / Mark read / Off),
  row slides with violet reveal, then action fires.
- **FAB**: pill "✎ Compose" bottom-right on phones; drawer Compose pill on desktop.
- Empty state: calm card, "No mail here." — honest, no demo data.
- Pull list from real IMAP; search pill filters current folder live (from/subject),
  clear (×) restores. Focused-inbox toggle sorts unread first. Conversation-view
  toggle groups same-subject threads with a count badge.

### 3. Drawer (navigation)
Overlay sheet on phones (scrim, slides from left, radius 0 24 24 0), persistent
260px sidebar ≥900px. Header: Sleek Mail + primary address. Account selector
(dropdown). Folder rows with icons + active pill highlight (violet wash):
Inbox, Starred (local stars), Sent, Drafts, Trash, Junk, Outbox.
Then Accounts, Settings. Status line at bottom (send readiness).

### 4. Thread view
Back arrow + actions row (Trash, Mark unread, Star). Subject as H2 (wraps).
Sender card: avatar, name, "to me · date" muted. Body in card, pre-wrap,
overflow-wrap anywhere. Bottom pill actions: **Reply** (primary gradient),
**Forward**. Default-reply setting controls Reply vs Reply-all prefill.

### 5. Compose
Full-height sheet on phones, centered card ≥700px. Header: ✕ discard · "Compose" ·
Send pill. From dropdown (cali@ / user2@), To, Subject, body textarea.
Undo-send setting delays the actual send with an Undo toast (0/5/10/30s).
Send-and-archive toggle returns to Inbox and marks the replied-to message read.
Signature (Settings) appended automatically.

### 6. Search
Search pill is always in the top bar (Gmail pattern). Typing filters the loaded
folder instantly, matches sender + subject, shows "Results for …" header with
clear. Esc/× exits search. (Server-side full-text search is a later backend item;
the UI never pretends results are wider than the loaded folder.)

### 7. Settings (Gmail-style) — see reusable pattern below
Sections with lavender section headers, grouped cards (radius 24):
- **General**: Theme (dropdown/radio dialog), Density, Default folder,
  Conversation view (toggle), Focused inbox — unread first (toggle),
  Reading pane on wide screens (toggle), Show sender address (toggle).
- **Composing & replies**: Default reply behavior (Reply / Reply all),
  Undo send period (0/5/10/30 seconds), Send & archive (toggle),
  Signature (expandable textarea row).
- **Notifications & gestures**: Notifications (toggle + Send test),
  Swipe action (Trash / Mark read / Off).
- **Accounts**: Default account (dropdown), Manage accounts (row → Accounts).
- **About**: Sleek Mail v0.4.2, primary user@example.com, send status.
Every control applies instantly and persists (localStorage `sleekmail.settings.v1`).
No dead settings: if it renders, it works.

## Reusable Sleek Settings pattern (for all Sleek apps)

Copy this pattern into other Sleek apps (Installer, Magisk, Launcher, …):

1. **Layout**: single column, max 760px, section header (13px, lavender,
   letter-spaced, uppercase) above a grouped card (radius 24, card gradient,
   1px violet border). Rows separated by hairline `rgba(168,107,255,.14)`.
2. **Row anatomy**: icon chip (36px, surface, radius 12) · label (16px) +
   description (13px muted) stacked · trailing control. Whole row is the tap
   target (≥56px). No truncation — label/description wrap.
3. **Dropdown selector row**: trailing value in lavender + chevron `›`.
   Tapping opens a **radio dialog** (centered sheet, radius 24, title = setting
   name, options as radio rows with violet filled radio + check, Cancel pill).
   Selecting applies instantly, closes, updates the row value. This is the
   Gmail-mobile pattern; use it instead of native `<select>` in settings.
4. **Toggle row**: trailing switch (52×32 pill, violet track when on, pink dot
   accent), tap anywhere on row flips it, applies instantly.
5. **Text row**: label + description + chevron, expands inline (textarea/input
   + Save pill) — used for Signature.
6. **Action row**: label + description + chevron, navigates (Manage accounts).
7. **Persistence**: one JSON blob per app (`sleekmail.settings.v1`), defaults
   merged on load, applied on boot before first paint (theme/density classes on
   `<body>`). Settings survive updates; unknown keys ignored.
8. **Search settings** (future): same search pill filters rows by label.
9. Correlating tabs/sections, never one mega-list; modifications off by default
   on fresh installs unless the user turns them on.

## Responsive
- <700px: drawer overlay, FAB, single column, search pill full width.
- 700–899px: wider cards, compose as card.
- ≥900px: persistent sidebar; optional reading pane (list + thread side by side)
  when enabled in Settings.
- Landscape short-height: compact top bar, compose body shrinks.
- No horizontal overflow at 320px; verified by screenshot at 412×915, 320×640,
  1280×800, 915×412.

## Backend contract (unchanged)
Login / accounts / messages / message / action / send / outbox APIs untouched.
Mail data, secrets, Stalwart, Resend key: not modified by this redesign.
Deploy = replace `/opt/sleek-mail-ui/index.html` only, with timestamped backup,
then verify `https://mail.example.com/mail/` 200 + `/mail/api/health` ok.
