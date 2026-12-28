///|
/// Outer frame shape for generated SVG avatars.
#derive(Eq, Debug)
pub(all) enum Shape {
  Square
  Rounded
  Circle
}

///|
fn is_hex_digit(c : Char) -> Bool {
  (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F')
}

///|
/// Strip an optional leading `#` and validate a 3- or 6-digit hex colour,
/// falling back to `fallback` if invalid.
fn sanitize_hex(color : String, fallback : String) -> String {
  let chars = color.to_array()
  let start = if chars.length() > 0 && chars[0] == '#' { 1 } else { 0 }
  let len = chars.length() - start
  if len != 3 && len != 6 {
    return fallback
  }
  let out : Array[Char] = []
  let mut i = start
  while i < chars.length() {
    let c = chars[i]
    if !is_hex_digit(c) {
      return fallback
    }
    out.push(c)
    i = i + 1
  }
  String::from_array(out)
}

///|
fn shape_clip_prefix(shape : Shape, side : Int32) -> String {
  match shape {
    Square => ""
    Rounded => {
      let rx = side / 6
      "<defs><clipPath id=\"clip\"><rect width=\"\{side}\" height=\"\{side}\" rx=\"\{rx}\" ry=\"\{rx}\"/></clipPath></defs><g clip-path=\"url(#clip)\">"
    }
    Circle => {
      let half = side / 2
      "<defs><clipPath id=\"clip\"><circle cx=\"\{half}\" cy=\"\{half}\" r=\"\{half}\"/></clipPath></defs><g clip-path=\"url(#clip)\">"
    }
  }
}

///|
fn shape_clip_suffix(shape : Shape) -> String {
  match shape {
    Square => ""
    Rounded => "</g>"
    Circle => "</g>"
  }
}

///|
/// Build the SVG markup for a square bitmap with the given fill colour.
/// `cell` is the pixel size of one cell, `margin` is the border width
/// measured in cells, `bg` is the hex background colour, and `shape`
/// selects the outer frame (`Square`, `Rounded`, or `Circle`).
pub fn svg_for_grid(
  grid : Array[Array[Bool]],
  fill : String,
  cell~ : Int32 = 40,
  margin~ : Int32 = 1,
  bg~ : String = "f4f4f4",
  shape~ : Shape = Square,
) -> String {
  let n = if grid.length() > 0 { grid.length() } else { 5 }
  let side = (n + 2 * margin) * cell
  let safe_fill = sanitize_hex(fill, "333333")
  let safe_bg = sanitize_hex(bg, "f4f4f4")
  let mut out = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"\{side}\" height=\"\{side}\" viewBox=\"0 0 \{side} \{side}\">"
  out = out + shape_clip_prefix(shape, side)
  out = out +
    "<rect width=\"\{side}\" height=\"\{side}\" fill=\"#\{safe_bg}\"/>"
  let mut r = 0
  while r < grid.length() {
    let row = grid[r]
    let mut c = 0
    while c < row.length() {
      if row[c] {
        let x = (c + margin) * cell
        let y = (r + margin) * cell
        out = out +
          "<rect x=\"\{x}\" y=\"\{y}\" width=\"\{cell}\" height=\"\{cell}\" fill=\"#\{safe_fill}\"/>"
      }
      c = c + 1
    }
    r = r + 1
  }
  out + shape_clip_suffix(shape) + "</svg>"
}

///|
/// Render the deterministic identicon SVG for `text`: the same input
/// always produces the same bytes, on every target.
pub fn render_svg(
  text : String,
  cell~ : Int32 = 40,
  margin~ : Int32 = 1,
  bg~ : String = "f4f4f4",
  shape~ : Shape = Square,
  grid_size~ : Int32 = 5,
) -> String {
  let seed = hash_text(text)
  let grid = grid_from_hash_sized(seed, grid_size)
  let fill = rgb_hex(color_from_hash(seed))
  svg_for_grid(grid, fill, cell~, margin~, bg~, shape~)
}
