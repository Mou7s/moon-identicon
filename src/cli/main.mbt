///|
/// moon-identicon CLI.
///
///   moon-identicon <text>             identicon SVG on stdout
///   moon-identicon --initials <text>  initials avatar SVG on stdout

///|
fn main {
  let args : Array[String] = @env.args()
  let mut initials = false
  let mut text = ""
  let mut i = 1
  while i < args.length() {
    let a = args[i]
    if a == "--initials" {
      initials = true
    } else if text == "" {
      text = a
    }
    i = i + 1
  }
  if text == "" {
    println("usage: moon-identicon [--initials] <text>")
  } else if initials {
    println(@lib.render_initials_svg(text))
  } else {
    println(@lib.render_svg(text))
  }
}
