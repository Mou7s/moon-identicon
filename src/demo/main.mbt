///|
/// Runnable demo: `moon run src/demo`
///
/// Prints a deterministic identicon and an initials avatar as SVG, with a
/// short summary line each so the output is easy to eyeball.

///|
fn main {
  let name = "alice"
  let seed = @lib.hash_text(name)
  let grid = @lib.grid_from_hash(seed)
  let fill = @lib.rgb_hex(@lib.color_from_hash(seed))
  println("identicon(\{name}): cells=\{@lib.filled_cells(grid)} fill=#\{fill}")
  println(@lib.render_svg(name))
  println("---")
  println("initials(Mou7s): label=\{@lib.initials_of("Mou7s")}")
  println(@lib.render_initials_svg("Mou7s"))
}
