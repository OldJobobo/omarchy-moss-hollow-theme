# Moss Hollow — Design Notes

## Inspiration & Mood

Moss Hollow is built around the hushed, damp atmosphere of a Pacific Northwest old-growth rainforest floor after rain: misty pine slate (`#2D3B3A`), olive moss and sage lichen, forest fern, warm cedar ochre and amber bark, weathered driftwood stone, and cool rainwater creek mist.

## Surface & Contrast Architecture

The theme preserves its signature Everforest-leaning misty pine slate surface (`#2D3B3A`) alongside Deep Hollow Slate (`#263332`), Deepest Hollow (`#1F2928`), and Damp Ledge (`#374745`). Primary foreground text uses Lichen Parchment (`#D1C9B3`, `7.1:1` over `#2D3B3A`—blending Miasma's `#C2C2B0` stone with Everforest's `#D3C6AA` parchment) while keeping Driftwood Stone (`#8A8A7E`) as secondary/subdued text and Lichen Mist (`#73827D`) for comments.

## Everforest × Miasma Base24 Accents

Built as an Everforest × Miasma mashup—Miasma's earthy, no-purple normals paired with Everforest's luminous woodland brights—every semantic role keeps clear separation and strict bright-slot monotonicity (`color9`–`color14` strictly higher luminance than `color1`–`color6`):

- **Olive Moss (`#828D52`) & Sage Lichen (`#A7C080`)** — primary accent, keywords, focus borders, and bar highlights.
- **Forest Fern (`#658F65`) & Wet Moss (`#7D9F61`)** — strings, success states, and organic growth cues.
- **Miasma Ochre (`#C29B56`) & Warm Sandstone (`#DBBC7F`)** — warnings, classes, and locked window groups.
- **Cedar Amber (`#BB7744`) & Apricot Sap (`#E69875`)** — warm earth/resin accents for types, constants, and numbers.
- **Rainwater Creek (`#6F91A3`) & Mist Seafoam (`#7FBBB3`)** — cool water operators, support roles, and stream tones.
- **Clay Rust (`#BD6D5A` / `#D88773`) & Peat Bark (`#685742`)** — earthy terracotta-rust errors and deep bark tones.

## Motion & Shell Ergonomics

Hyprland windows settle on an unhurried `mossDrift` cubic-bezier curve with `8px` corners, olive-moss-to-pine-slate active borders (`rgb(828D52)` → `rgb(2D3B3A)`), gentle frosted blur (`size = 7`, `passes = 2`), and deep hollow shadows (`#1F2928`).
