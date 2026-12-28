///|
fn parse_shape_str(s : String) -> @lib.Shape {
  if s == "rounded" {
    @lib.Shape::Rounded
  } else if s == "circle" {
    @lib.Shape::Circle
  } else {
    @lib.Shape::Square
  }
}

///|
/// Render a deterministic identicon SVG for browser/JS callers.
#export_name("render_identicon")
pub fn render_identicon(
  text : String,
  cell : Int32,
  margin : Int32,
  bg : String,
  shape : String,
  grid_size : Int32,
) -> String {
  @lib.render_svg(
    text,
    cell~,
    margin~,
    bg~,
    shape=parse_shape_str(shape),
    grid_size~,
  )
}

///|
/// Render a deterministic initials avatar SVG for browser/JS callers.
#export_name("render_initials")
pub fn render_initials(
  text : String,
  cell : Int32,
  margin : Int32,
  shape : String,
  max_chars : Int32,
) -> String {
  @lib.render_initials_svg(
    text,
    cell~,
    margin~,
    shape=parse_shape_str(shape),
    max_chars~,
  )
}

///|
/// Encode an SVG string as a Data URI.
#export_name("to_data_uri")
pub fn to_data_uri(svg : String) -> String {
  @lib.to_data_uri(svg)
}

///|
/// Return the 6-digit hex fill colour derived from `text`.
#export_name("color_hex")
pub fn color_hex(text : String) -> String {
  @lib.rgb_hex(@lib.color_from_hash(@lib.hash_text(text)))
}

///|
/// Return the 8-digit lowercase hex representation of the 32-bit hash.
#export_name("hash_hex")
pub fn hash_hex(text : String) -> String {
  let digits = "0123456789abcdef".to_array()
  let seed = @lib.hash_text(text)
  let out : Array[Char] = []
  let mut i = 7
  while i >= 0 {
    let nibble = (seed >> (i * 4)) & 0xF
    out.push(digits[nibble])
    i = i - 1
  }
  String::from_array(out)
}
