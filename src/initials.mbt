///|
fn single_char_string(c : Char) -> String {
  let arr : Array[Char] = [c]
  String::from_array(arr)
}

///|
fn to_ascii_upper(c : Char) -> Char {
  if c.is_ascii() && c.is_ascii_lowercase() {
    (c.to_int() - 32).unsafe_to_char()
  } else {
    c
  }
}

///|
fn is_word_separator(c : Char) -> Bool {
  c == ' ' ||
  c == '\t' ||
  c == '\n' ||
  c == '\r' ||
  c == '-' ||
  c == '_' ||
  c == '.' ||
  c == '/'
}

///|
fn is_ascii_alnum(c : Char) -> Bool {
  c.is_ascii() &&
  (c.is_ascii_digit() || c.is_ascii_lowercase() || c.is_ascii_uppercase())
}

///|
/// Escape XML/SVG special characters in `text`.
pub fn escape_xml(text : String) -> String {
  let mut out = ""
  for c in text {
    if c == '&' {
      out = out + "&amp;"
    } else if c == '<' {
      out = out + "&lt;"
    } else if c == '>' {
      out = out + "&gt;"
    } else if c == '"' {
      out = out + "&quot;"
    } else if c == '\'' {
      out = out + "&apos;"
    } else {
      out = out + single_char_string(c)
    }
  }
  out
}

///|
/// Single-character avatar label for `text`: the first ASCII letter or
/// digit found, upper-cased; `?` when there is none. Non-ASCII text
/// becomes `?` instead of risking a missing glyph in the SVG renderer.
pub fn initials_of(text : String) -> String {
  for c in text {
    if is_ascii_alnum(c) {
      return single_char_string(to_ascii_upper(c))
    }
  }
  "?"
}

///|
/// Extract an avatar label supporting multi-word ASCII initials (e.g.
/// `"Alice Smith"` -> `"AS"`) as well as non-ASCII / CJK first
/// characters (e.g. `"你好"` -> `"你"`). Falls back to `"?"` when no
/// usable character is present.
pub fn initials_label(text : String, max_chars~ : Int32 = 2) -> String {
  let limit = if max_chars < 1 {
    1
  } else if max_chars > 2 {
    2
  } else {
    max_chars
  }
  let picked : Array[Char] = []
  let mut in_word = false
  let mut first_non_ascii : Char? = None
  for c in text {
    if is_word_separator(c) {
      in_word = false
    } else if is_ascii_alnum(c) {
      if !in_word && picked.length() < limit {
        picked.push(to_ascii_upper(c))
      }
      in_word = true
    } else if !c.is_ascii() {
      match first_non_ascii {
        None => first_non_ascii = Some(c)
        Some(_) => ()
      }
      in_word = true
    }
  }
  if picked.length() > 0 {
    String::from_array(picked)
  } else {
    match first_non_ascii {
      Some(c) => single_char_string(c)
      None => "?"
    }
  }
}

///|
/// Render an initials avatar SVG: the label centred on a hash-derived
/// background colour. Supports multi-word initials, Unicode/CJK
/// characters, and outer frame shapes (`Square`, `Rounded`, `Circle`).
pub fn render_initials_svg(
  text : String,
  cell~ : Int32 = 40,
  margin~ : Int32 = 1,
  shape~ : Shape = Square,
  max_chars~ : Int32 = 2,
) -> String {
  let seed = hash_text(text)
  let fill = rgb_hex(color_from_hash(seed))
  let side = (5 + 2 * margin) * cell
  let raw_label = initials_label(text, max_chars~)
  let label = escape_xml(raw_label)
  let is_two_chars = raw_label.to_array().length() >= 2
  let font = if is_two_chars { side * 42 / 100 } else { side * 55 / 100 }
  let x = side / 2
  let y = side / 2 + font / 3
  let mut out = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"\{side}\" height=\"\{side}\" viewBox=\"0 0 \{side} \{side}\">"
  out = out + shape_clip_prefix(shape, side)
  out = out + "<rect width=\"\{side}\" height=\"\{side}\" fill=\"#\{fill}\"/>"
  out = out +
    "<text x=\"\{x}\" y=\"\{y}\" font-family=\"Helvetica,Arial,sans-serif\" font-size=\"\{font}\" font-weight=\"600\" fill=\"#ffffff\" text-anchor=\"middle\">\{label}</text>"
  out + shape_clip_suffix(shape) + "</svg>"
}
