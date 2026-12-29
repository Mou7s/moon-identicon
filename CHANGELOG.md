# Changelog

All notable changes to `moon-identicon` are documented in this file.

## [0.2.1] - 2026-12-29

### Changed
- Adopted MoonCakes module namespace `Mou7s/moon_identicon` for publishing on `mooncakes.io`.
- Migrated `Shape` to `#derive(Eq, Debug)` and `src/web` to `pkgtype(kind: "foreign_library")` with `#export_name` attributes for zero warnings on MoonBit `v1.0.0-rc3`.

## [0.2.0] - 2026-12-28

### Added
- **Configurable shapes & custom backgrounds**: Added `Shape` (`Square`, `Rounded`, `Circle`) and validated hex `bg` background option to `svg_for_grid`, `render_svg`, and `render_initials_svg`.
- **7×7 grid resolution**: Added `grid_from_hash_sized(seed, size)` and `grid_size` parameter on `render_svg` (defaulting to 5×5 for full backwards compatibility).
- **Multi-word & Unicode/CJK initials + XML escaping**: Added `initials_label(text, max_chars?)` and `escape_xml(text)` to safely handle multi-word names (e.g. `"Alice Smith"` → `"AS"`), CJK characters, and XML/SVG special characters.
- **Data URI helpers**: Added `to_data_uri(svg)` and `render_data_uri(...)` for direct `<img src="...">` and CSS `url(...)` embedding.
- **Enhanced CLI**: Added `--size`/`--cell`, `--margin`, `--shape`, `--grid`, `--bg`, `--data-uri`, and `-h`/`--help` flags with input validation and whitebox CLI tests.
- **Multi-target CI matrix**: Expanded GitHub Actions to run `moon fmt --check` plus `moon build` and `moon test` across all four MoonBit targets (`wasm-gc`, `wasm`, `js`, `native`) with 37 tests including golden vectors and XSS/injection sanitisation tests.
- **MoonBit-powered Web Playground**: Added `src/web/` JS ESM export bridge, zero-dependency interactive Playground (`web/index.html`), automated GitHub Pages deployment (`https://mou7s.github.io/moon-identicon/`), and a 6-avatar SVG gallery in `README.md`.

### Changed
- Updated `LICENSE` copyright attribution to `Mou7s` and completed `moon.mod` package metadata (`repository`, `readme`).

## [0.1.0] - 2026-12-22

### Added
- Initial Hackathon MVP: deterministic FNV-1a 32-bit hash, 5×5 symmetric identicon bitmap, HSL-to-RGB contrast-safe colour derivation, SVG renderer, ASCII initials avatar, basic CLI/demo, 18 tests, MIT license, and CI workflow.
