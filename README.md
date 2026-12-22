# moon-identicon

Deterministic identicon and initials-avatar SVG generator for [MoonBit](https://www.moonbitlang.com/).

Same text in → same avatar out, on every target. No I/O, no RNG, no
dependencies beyond the standard library.

Built for the **2026 MoonBit Online Open-Source Hackathon** (December
session). It fills a gap in Mooncakes: the registry has SVG libraries and
image codecs, but no identicon / deterministic-avatar generator.

## How it works

1. `hash_text` hashes the Unicode code points of the input (FNV-1a-style,
   32-bit) into a deterministic seed.
2. `grid_from_hash` turns 15 bits of the seed into a 5×5 bitmap mirrored
   around the centre column.
3. `color_from_hash` derives an HSL colour (hue 0–359, saturation
   55–75%, lightness 42–72%) and converts it to RGB.
4. `render_svg` / `render_initials_svg` emit a self-contained SVG.

All functions are pure, so the library runs on `wasm`, `wasm-gc`, `js` and
`native` targets.

## API

| Function | Description |
|---|---|
| `hash_text(text)` | Deterministic 32-bit hash over Unicode code points |
| `grid_from_hash(seed)` | 5×5 symmetric bitmap; empty seed still gets one centre cell |
| `filled_cells(grid)` | Count of turned-on cells |
| `hsl_to_rgb(h, s, l)` | HSL → RGB; hue wraps, s/l clamped to 0..=100 |
| `color_from_hash(seed)` | Hash → readable HSL colour → RGB |
| `rgb_hex((r, g, b))` | Six lowercase hex digits, channels clamped |
| `svg_for_grid(grid, fill, cell?, margin?)` | SVG for a bitmap and fill colour |
| `render_svg(text, cell?, margin?)` | Identicon SVG for text |
| `initials_of(text)` | First ASCII letter/digit, upper-cased, else `?` |
| `render_initials_svg(text, cell?, margin?)` | Initials avatar SVG |

## Quick start

```sh
moon test            # 18 tests: unit + integration
moon run src/demo    # prints a sample identicon and initials avatar
moon run src/cli -- alice
moon run src/cli -- --initials Mou7s
```

Expected demo summary lines:

```text
identicon(alice): cells=15 fill=#e2843c
...
initials(Mou7s): label=M
...
```

Each `println` of the full SVG is a single line, so you can save it:

```sh
moon run src/cli -- alice > alice.svg
```

## Usage

```moonbit
let svg = @lib.render_svg("alice@example.com")
let avatar = @lib.render_initials_svg("Mou7s")

// lower-level helpers
let seed = @lib.hash_text("alice")          // 0x... seed
let grid = @lib.grid_from_hash(seed)        // Array[Array[Bool]], 5x5
let fill = @lib.rgb_hex(@lib.color_from_hash(seed)) // "e2843c"
```

## Layout

- `src/hash.mbt` — deterministic hash
- `src/grid.mbt` — symmetric 5×5 bitmap
- `src/color.mbt` — HSL→RGB, hash→colour, hex formatting
- `src/svg.mbt` — SVG rendering for bitmaps
- `src/initials.mbt` — initials avatar rendering
- `src/cli/` — command-line entry point
- `src/demo/` — runnable demo
- `src/*_test.mbt` — tests (18 cases)

## Acceptance notes

- Original project; no existing MoonCakes package covers identicons or
  deterministic avatars (searched registry for identicon / avatar /
  gravatar). Related sibling packages are generic SVG renderers or image
  codecs, not avatar generators.
- Reproducible: `moon test` and `moon run src/demo` (see Quick start).
- CI (`.github/workflows/ci.yml`) runs `moon fmt --check`, `moon build`
  and `moon test` on every push.

## License

MIT. See [LICENSE](LICENSE).
