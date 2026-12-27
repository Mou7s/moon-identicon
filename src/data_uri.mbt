///|
/// Encode an SVG string into a `data:image/svg+xml;utf8,...` Data URI
/// suitable for direct use in `<img src="...">` or CSS `url(...)`.
pub fn to_data_uri(svg : String) -> String {
  let mut out = "data:image/svg+xml;utf8,"
  for c in svg {
    if c == '%' {
      out = out + "%25"
    } else if c == '#' {
      out = out + "%23"
    } else if c == '<' {
      out = out + "%3C"
    } else if c == '>' {
      out = out + "%3E"
    } else if c == '"' {
      out = out + "%22"
    } else if c == '\'' {
      out = out + "%27"
    } else if c == '&' {
      out = out + "%26"
    } else if c == '?' {
      out = out + "%3F"
    } else if c == '\n' {
      out = out + "%0A"
    } else if c == '\r' {
      out = out + "%0D"
    } else if c == ' ' {
      out = out + "%20"
    } else {
      let arr : Array[Char] = [c]
      out = out + String::from_array(arr)
    }
  }
  out
}

///|
/// Convenience helper that renders an identicon SVG for `text` and
/// immediately encodes it as a Data URI.
pub fn render_data_uri(
  text : String,
  cell~ : Int32 = 40,
  margin~ : Int32 = 1,
  bg~ : String = "f4f4f4",
  shape~ : Shape = Square,
  grid_size~ : Int32 = 5,
) -> String {
  to_data_uri(render_svg(text, cell~, margin~, bg~, shape~, grid_size~))
}
