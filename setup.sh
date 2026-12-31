#!/bin/sh
# Sleek Design — setup checklist
set -eu
cd "$(dirname "$0")"
# Design specs (Figma-first). No build step.
echo "1. Read README.md and THEMES.md for the design tokens."
echo "2. Replace YOUR_FILE_ID in README.md with your own Figma file id,"
echo "   or duplicate the specs into a new Figma file."
echo "3. Specs: board-launcher-spec.md, installer-kitsune-spec.md, mail-gmail-spec.md"
