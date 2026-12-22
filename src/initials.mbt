///|
fn single_char_string(c : Char) -> String {
  let arr : Array[Char] = [c]
  String::from_array(arr)
}

///|
/// Single-character avatar label for `text`: the first ASCII letter or
/// digit found, upper-cased; `?` when there is none. Non-ASCII text
/// becomes `?` instead of risking a missing glyph in the SVG renderer.
pub fn initials_of(text : String) -> String {
  for c in text {
    if c.is_ascii() && c.is_ascii_digit() {
      return single_char_string(c)
    } else if c.is_ascii() && c.is_ascii_lowercase() {
      let up : Char = (c.to_int() - 32).unsafe_to_char()
      return single_char_string(up)
    } else if c.is_ascii() && c.is_ascii_uppercase() {
      return single_char_string(c)
    }
  }
  "?"
}

///|
/// Render an initials avatar SVG: the label from `initials_of` centred on
/// a hash-derived background colour.
pub fn render_initials_svg(
  text : String,
  cell~ : Int32 = 40,
  margin~ : Int32 = 1,
) -> String {
  let seed = hash_text(text)
  let fill = rgb_hex(color_from_hash(seed))
  let side = (5 + 2 * margin) * cell
  let label = initials_of(text)
  let font = side * 55 / 100
  let x = side / 2
  let y = side / 2 + font / 3
  let mut out = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"\{side}\" height=\"\{side}\" viewBox=\"0 0 \{side} \{side}\">"
  out = out + "<rect width=\"\{side}\" height=\"\{side}\" fill=\"#\{fill}\"/>"
  out = out +
    "<text x=\"\{x}\" y=\"\{y}\" font-family=\"Helvetica,Arial,sans-serif\" font-size=\"\{font}\" font-weight=\"600\" fill=\"#ffffff\" text-anchor=\"middle\">\{label}</text>"
  out + "</svg>"
}
