///|
/// moon-identicon CLI.
///
///   moon-identicon [options] <text>
///
/// Options:
///   --initials                 Render an initials avatar instead of identicon
///   --size <px>                Cell size in pixels (default: 40)
///   --margin <n>               Border margin in cells (default: 1)
///   --shape <square|rounded|circle>
///                              Outer frame shape (default: square)
///   --grid <5|7>               Identicon grid size (default: 5)
///   --bg <hex>                 Background hex colour (default: f4f4f4)
///   --data-uri                 Output a data:image/svg+xml;utf8,... URI
///   -h, --help                 Show this help message

///|
struct CliConfig {
  initials : Bool
  cell : Int32
  margin : Int32
  shape : @lib.Shape
  grid_size : Int32
  bg : String
  data_uri : Bool
  show_help : Bool
  text : String
}

///|
fn usage_text() -> String {
  "usage: moon-identicon [--initials] [--size <px>] [--margin <n>] [--shape <square|rounded|circle>] [--grid <5|7>] [--bg <hex>] [--data-uri] <text>"
}

///|
fn parse_non_neg_int(s : String) -> Int32? {
  let chars = s.to_array()
  if chars.length() == 0 {
    return None
  }
  let mut acc : Int32 = 0
  for c in chars {
    if !c.is_ascii() || !c.is_ascii_digit() {
      return None
    }
    acc = acc * 10 + (c.to_int() - '0'.to_int())
  }
  Some(acc)
}

///|
fn parse_shape(s : String) -> @lib.Shape? {
  if s == "square" {
    Some(@lib.Shape::Square)
  } else if s == "rounded" {
    Some(@lib.Shape::Rounded)
  } else if s == "circle" {
    Some(@lib.Shape::Circle)
  } else {
    None
  }
}

///|
fn parse_args(args : Array[String]) -> Result[CliConfig, String] {
  let mut initials = false
  let mut cell : Int32 = 40
  let mut margin : Int32 = 1
  let mut shape : @lib.Shape = @lib.Shape::Square
  let mut grid_size : Int32 = 5
  let mut bg = "f4f4f4"
  let mut data_uri = false
  let mut show_help = false
  let mut text = ""
  let mut i = 1
  while i < args.length() {
    let a = args[i]
    if a == "-h" || a == "--help" {
      show_help = true
    } else if a == "--initials" {
      initials = true
    } else if a == "--data-uri" {
      data_uri = true
    } else if a == "--size" || a == "--cell" {
      if i + 1 >= args.length() {
        return Err("missing value for \{a}")
      }
      i = i + 1
      match parse_non_neg_int(args[i]) {
        Some(v) if v > 0 => cell = v
        _ => return Err("invalid positive integer for \{a}: \{args[i]}")
      }
    } else if a == "--margin" {
      if i + 1 >= args.length() {
        return Err("missing value for --margin")
      }
      i = i + 1
      match parse_non_neg_int(args[i]) {
        Some(v) => margin = v
        None =>
          return Err("invalid non-negative integer for --margin: \{args[i]}")
      }
    } else if a == "--grid" {
      if i + 1 >= args.length() {
        return Err("missing value for --grid")
      }
      i = i + 1
      if args[i] == "5" {
        grid_size = 5
      } else if args[i] == "7" {
        grid_size = 7
      } else {
        return Err("invalid --grid value (expected 5 or 7): \{args[i]}")
      }
    } else if a == "--shape" {
      if i + 1 >= args.length() {
        return Err("missing value for --shape")
      }
      i = i + 1
      match parse_shape(args[i]) {
        Some(s) => shape = s
        None =>
          return Err(
            "invalid --shape value (expected square, rounded, or circle): \{args[i]}",
          )
      }
    } else if a == "--bg" {
      if i + 1 >= args.length() {
        return Err("missing value for --bg")
      }
      i = i + 1
      bg = args[i]
    } else if a.has_prefix("-") {
      return Err("unknown option: \{a}")
    } else if text == "" {
      text = a
    } else {
      text = text + " " + a
    }
    i = i + 1
  }
  Ok({
    initials,
    cell,
    margin,
    shape,
    grid_size,
    bg,
    data_uri,
    show_help,
    text,
  })
}

///|
fn render_with_config(cfg : CliConfig) -> String {
  let svg = if cfg.initials {
    @lib.render_initials_svg(
      cfg.text,
      cell=cfg.cell,
      margin=cfg.margin,
      shape=cfg.shape,
    )
  } else {
    @lib.render_svg(
      cfg.text,
      cell=cfg.cell,
      margin=cfg.margin,
      bg=cfg.bg,
      shape=cfg.shape,
      grid_size=cfg.grid_size,
    )
  }
  if cfg.data_uri {
    @lib.to_data_uri(svg)
  } else {
    svg
  }
}

///|
fn main {
  match parse_args(@env.args()) {
    Err(msg) => {
      println("error: \{msg}")
      println(usage_text())
    }
    Ok(cfg) =>
      if cfg.show_help || cfg.text == "" {
        println(usage_text())
      } else {
        println(render_with_config(cfg))
      }
  }
}
