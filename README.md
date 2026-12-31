# Sleek Design — Figma-first workflow

Cali directive Dec 30, 2026: "Use figma for designs now... We need designs to go that way, not the scuffed ass way we been going."

## Figma file
- **Sleek Design System**: https://www.figma.com/design/YOUR_FILE_ID
- Team: Cali's team (Starter, View seat — MCP writes worked Dec 30)
- Enabled libraries in file: Material 3 Design Kit, Simple Design System, iOS/iPadOS 26+27, macOS/watchOS/visionOS 26
- Frames: `00 Tokens + Components` (1:2), Magisk Home (1:36), Modules (1:67), Su Popup (1:102), Misc (1:120), Mail Inbox (1:148), Mail Compose (1:175)
- Screenshots: `./sleek-figma-*.png`

## Kits researched (verified, no invented links)
- **RED / Xiaohongshu**: no official free Figma Community design-system file found. RED = Xiaohongshu: brand red #FF2442, generous radius, content-first, restrained palette (open-design.ai/plugins/design-system-xiaohongshu/, oh-my-design.kr/design-systems/xiaohongshu). Portfolio UI-kit rebuild exists (ruoxiwang.net/ui-kit-xiaohongshu), paid RedNote kit $19 on Gumroad (glorian5.gumroad.com/l/xsdorp) — do not buy without Cali approval. Takeaway for Sleek: restraint, one saturated accent, generous radius, content-first cards — mapped to Sleek pink as the single accent.
- **Material 3 Design Kit** (Google, CC BY 4.0): default Android base, already enabled in file. Use for component anatomy/states, retheme to Sleek.
- **Simple Design System** (Figma, CC BY 4.0): enabled, general starter.
- **iOS/iPadOS 26/27** (Apple license): enabled, reference only for Apple-platform mockups.
- **Untitled UI free / shadcn/ui / Carbon** (CC BY 4.0): quality web/dashboard references if needed later.
- **Sleek source**: concept image generated in chat Dec 30 (`concept-image (not included)`) — fox, pink-violet glass. Original implementation, no copied assets.

## Tokens
- bg #000000 · surface #120A24 · card #1A0F2E · line violet stroke 1px
- Sleek pink #FF6BCE → violet #A86BFF gradient (primary), lavender #E8B7FF
- text #F5F0FF · muted #B8ADD1
- Phantom Violet alternate stays in theme picker
- Radius: cards 24, buttons pill, inputs 16 · Spacing 4/8/12/16/20/24 · Touch ≥48
- Type: Inter/system 13 caption / 16 body / 20 title / 28 hero

## Workflow (every future UI build)
1. Design in Figma first: duplicate screen frame, use tokens/components above + M3 anatomy.
2. Screenshot frame (`get_screenshot`), send Cali concept, wait pick/feedback on look.
3. Implement in code to match frame (spacing/radius/type exact), emulator screenshot.
4. Compare side-by-side, fix deltas, ~5 refine passes, dropdown/settings audit.
5. Update Figma frame if code legitimately diverges; keep file as source of truth.
6. Credits: CC BY kits credited in app About/README where components derived.

## Tooling
- `/opt/hatch/bin/figma status|list-tools|call-tool`
- Load `figma-create-new-file` skill before create, `figma-use` (+generate-design/library) before use_figma writes.
- Starter/View seat + MCP monthly limits may throttle; batch writes in one use_figma call, reuse screenshots.

## Dec 30 cleanup v2
- Text fixed: token labels capitalized, glass-card spec no overflow, Type/Spacing shortened, nav Super/Term → Root/Shell, module subtitles sentence-case, Misc statuses clear.
- Su Popup: black background + header removed, frame transparent, dim violet glass backdrop 28%, floating card only, fox centered, equal Always/Deny buttons, "Auto-denies in 8 seconds".
- Mail: Compose pill widened (72/72/72/102), times right-aligned, account chevron removed from text, compose inset consistent, Send label clean.
- Screenshots v2: board/home/modules verified. Su/misc/mail/compose screenshots blocked: Figma MCP Starter plan tool-call limit hit after edits landed. Retry when limit resets; do not claim verified.
- Cali rules: always dark UIs, glass+dark, Sleek exact tokens default for Installer + Magisk (and Board/Launcher next).
- Rename pending in Figma (MCP limit): "Sleek default..." (1:4), "Sleek pink #FF6BCE" (1:12), "Theme: Sleek 🦊" (1:33), "Sleek root manager ♡" (1:39), Misc fork entry remove Kitsune wording (1:129). Visual style unchanged, label Sleek everywhere user-facing.

## Standing rule — emulator testing (Cali, Dec 30 2026)
- By default test apps on the VPS emulator (AVD sleek-mini) before claiming done.
- Turn emulator OFF when done. Clean up test files (APKs/screenshots kept in your local files folder only when deliverable).
- Never leave emulator running; mail/images/email stack untouched.

## Setup

See `setup.sh` for a guided checklist (it only prints steps and checks
prerequisites — it does not install, build, or change your system):

```sh
./setup.sh
```

Before use, replace the placeholders in this repo with your own values:
`example.com` (your domain), `203.0.113.10` (your server IP),
`YOUR_USERNAME` / `YOUR_GITHUB_USERNAME`, and `you@example.com`.
Never commit real passwords, API keys, signing keys, or `.env` files —
`.gitignore` is set up to keep them out.

By Cali.
