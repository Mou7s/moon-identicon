///|
/// Build the SVG markup for a 5x5 bitmap with the given fill colour.
/// `cell` is the pixel size of one cell and `margin` is the border width
/// measured in cells.
pub fn svg_for_grid(
  grid : Array[Array[Bool]],
  fill : String,
  cell~ : Int32 = 40,
  margin~ : Int32 = 1,
) -> String {
  let side = (5 + 2 * margin) * cell
  let mut out = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"\{side}\" height=\"\{side}\" viewBox=\"0 0 \{side} \{side}\">"
  out = out + "<rect width=\"\{side}\" height=\"\{side}\" fill=\"#f4f4f4\"/>"
  let mut r = 0
  while r < 5 {
    let mut c = 0
    while c < 5 {
      if grid[r][c] {
        let x = (c + margin) * cell
        let y = (r + margin) * cell
        out = out +
          "<rect x=\"\{x}\" y=\"\{y}\" width=\"\{cell}\" height=\"\{cell}\" fill=\"#\{fill}\"/>"
      }
      c = c + 1
    }
    r = r + 1
  }
  out + "</svg>"
}

///|
/// Render the deterministic identicon SVG for `text`: the same input
/// always produces the same bytes, on every target.
pub fn render_svg(
  text : String,
  cell~ : Int32 = 40,
  margin~ : Int32 = 1,
) -> String {
  let seed = hash_text(text)
  let grid = grid_from_hash(seed)
  let fill = rgb_hex(color_from_hash(seed))
  svg_for_grid(grid, fill, cell~, margin~)
}
