# moon-identicon

[![CI](https://github.com/Mou7s/moon-identicon/actions/workflows/ci.yml/badge.svg)](https://github.com/Mou7s/moon-identicon/actions/workflows/ci.yml)
[![Deploy Playground](https://github.com/Mou7s/moon-identicon/actions/workflows/pages.yml/badge.svg)](https://mou7s.github.io/moon-identicon/)
[![MoonCakes](https://img.shields.io/badge/mooncakes.io-Mou7s%2Fmoon__identicon-purple)](https://mooncakes.io/docs/Mou7s/moon_identicon)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Deterministic identicon and initials-avatar SVG generator for [MoonBit](https://www.moonbitlang.com/).

**Try it live (compiled from MoonBit → JS ESM):** [https://mou7s.github.io/moon-identicon/](https://mou7s.github.io/moon-identicon/)

Same text in → same avatar out, on every target. No I/O, no RNG, no
dependencies beyond the standard library.

Built for the **2026 MoonBit Online Open-Source Hackathon** (December
session). It fills a gap in Mooncakes: the registry has SVG libraries and
image codecs, but no identicon / deterministic-avatar generator.

## Gallery

| `alice` (5×5 Square) | `mou7s` (7×7 Rounded Dark) | `moonbit` (5×5 Circle) | `"Alice Smith"` (Circle) | `"月兔"` (Rounded CJK) | `"Mou7s"` (Square) |
| :---: | :---: | :---: | :---: | :---: | :---: |
| ![alice](assets/alice-5x5.svg) | ![mou7s](assets/mou7s-7x7-rounded.svg) | ![moonbit](assets/moonbit-5x5-circle.svg) | ![Alice Smith](assets/initials-as-circle.svg) | ![月兔](assets/initials-zh-rounded.svg) | ![Mou7s](assets/initials-mou7s-square.svg) |

## How it works

1. `hash_text` hashes the Unicode code points of the input (FNV-1a-style,
   32-bit) into a deterministic seed.
2. `grid_from_hash` / `grid_from_hash_sized` turn bits of the seed into a
   symmetric 5×5 (default) or 7×7 bitmap mirrored around the centre column.
3. `color_from_hash` derives an HSL colour (hue 0–359, saturation
   55–75%, lightness 42–72%) and converts it to RGB.
4. `render_svg` / `render_initials_svg` emit a self-contained SVG (square,
   rounded, or circle), and `to_data_uri` / `render_data_uri` encode it as
   a ready-to-use `data:image/svg+xml;utf8,...` URI.

All functions are pure, so the library runs on `wasm`, `wasm-gc`, `js` and
`native` targets.

## API

| Function / Type | Description |
|---|---|
| `hash_text(text)` | Deterministic 32-bit hash over Unicode code points |
| `grid_from_hash(seed)` | 5×5 symmetric bitmap; empty seed still gets one centre cell |
| `grid_from_hash_sized(seed, size)` | Symmetric 5×5 (`size <= 5`) or 7×7 (`size > 5`) bitmap |
| `filled_cells(grid)` | Count of turned-on cells |
| `hsl_to_rgb(h, s, l)` | HSL → RGB; hue wraps, s/l clamped to 0..=100 |
| `color_from_hash(seed)` | Hash → readable HSL colour → RGB |
| `rgb_hex((r, g, b))` | Six lowercase hex digits, channels clamped |
| `Shape` | Outer frame shape enum: `Square`, `Rounded`, `Circle` |
| `svg_for_grid(grid, fill, cell?, margin?, bg?, shape?)` | SVG for a bitmap, fill/background colour, and shape |
| `render_svg(text, cell?, margin?, bg?, shape?, grid_size?)` | Identicon SVG for text (5×5 by default, optional 7×7) |
| `initials_of(text)` | First ASCII letter/digit, upper-cased, else `?` |
| `initials_label(text, max_chars?)` | Multi-word ASCII initials (`"Alice Smith"` → `"AS"`) or first Unicode/CJK character |
| `escape_xml(text)` | Escape XML/SVG reserved characters (`&`, `<`, `>`, `"`, `'`) |
| `render_initials_svg(text, cell?, margin?, shape?, max_chars?)` | Initials avatar SVG with multi-word/Unicode support |
| `to_data_uri(svg)` | Encode an SVG string as `data:image/svg+xml;utf8,...` |
| `render_data_uri(text, cell?, margin?, bg?, shape?, grid_size?)` | Render identicon directly as a Data URI |

## Quick start

Install from [mooncakes.io](https://mooncakes.io/docs/Mou7s/moon_identicon):

```sh
moon add Mou7s/moon_identicon
```

Or run locally from source:

```sh
moon test            # 37 tests across unit, CLI, boundary & golden vectors
moon run src/demo    # prints a sample identicon and initials avatar
moon run src/cli -- alice
moon run src/cli -- --initials --shape circle "Alice Smith"
moon run src/cli -- --grid 7 --shape rounded --bg "#1e1e2e" mou7s > mou7s.svg
moon run src/cli -- --data-uri mou7s
```

CLI options:

| Flag | Description | Default |
|---|---|---|
| `--initials` | Render initials avatar instead of identicon | off |
| `--size <px>` / `--cell <px>` | Cell size in pixels | `40` |
| `--margin <n>` | Border margin in cells | `1` |
| `--shape <square\|rounded\|circle>` | Outer frame shape | `square` |
| `--grid <5\|7>` | Identicon grid size | `5` |
| `--bg <hex>` | Background hex colour | `f4f4f4` |
| `--data-uri` | Output `data:image/svg+xml;utf8,...` URI | off |
| `-h`, `--help` | Show CLI usage | — |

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
// Default 5x5 square identicon
let svg = @lib.render_svg("alice@example.com")

// 7x7 rounded identicon with a custom dark background
let rounded = @lib.render_svg(
  "mou7s",
  grid_size=7,
  bg="#1e1e2e",
  shape=@lib.Shape::Rounded,
)

// Circular initials avatar (supports multi-word & Unicode/CJK)
let avatar = @lib.render_initials_svg("Alice Smith", shape=@lib.Shape::Circle)

// Ready-to-embed Data URI for <img src="...">
let uri = @lib.render_data_uri("alice@example.com")

// Lower-level helpers
let seed = @lib.hash_text("alice")                  // 0x... seed
let grid = @lib.grid_from_hash(seed)                // Array[Array[Bool]], 5x5
let fill = @lib.rgb_hex(@lib.color_from_hash(seed)) // "e2843c"
```

## Layout

- `src/hash.mbt` — deterministic hash
- `src/grid.mbt` — symmetric 5×5 / 7×7 bitmap
- `src/color.mbt` — HSL→RGB, hash→colour, hex formatting
- `src/svg.mbt` — SVG rendering, `Shape`, hex colour sanitisation
- `src/initials.mbt` — multi-word/Unicode initials avatar & XML escaping
- `src/data_uri.mbt` — SVG Data URI encoding
- `src/cli/` — command-line entry point & whitebox CLI tests
- `src/demo/` — runnable demo
- `src/web/` — MoonBit JS ESM export bridge for browser playground
- `web/` — zero-dependency interactive Playground UI (deployed to GitHub Pages)
- `assets/` — generated sample SVG gallery
- `src/*_test.mbt` — tests (37 cases including golden vectors & security tests)

## Acceptance notes

- Original project; no existing MoonCakes package covers identicons or
  deterministic avatars (searched registry for identicon / avatar /
  gravatar). Related sibling packages are generic SVG renderers or image
  codecs, not avatar generators.
- Reproducible: `moon test` and `moon run src/demo` (see Quick start).
- CI (`.github/workflows/ci.yml`) runs `moon fmt --check` and a 4-target
  build/test matrix (`wasm-gc`, `wasm`, `js`, `native`) on every push.

## License

MIT. See [LICENSE](LICENSE).
