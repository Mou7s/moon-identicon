///|
fn count_occurrences(hay : String, needle : String) -> Int32 {
  let hc = hay.to_array()
  let nc = needle.to_array()
  let hn = hc.length()
  let nn = nc.length()
  if nn == 0 {
    return 0
  }
  let mut count = 0
  let mut i = 0
  while i + nn <= hn {
    let mut j = 0
    let mut ok = true
    while j < nn {
      if hc[i + j] != nc[j] {
        ok = false
        j = nn
      }
      j = j + 1
    }
    if ok {
      count = count + 1
      i = i + nn
    } else {
      i = i + 1
    }
  }
  count
}

///|
test "svg has one rect per filled cell plus the background" {
  let name = "alice"
  let seed = @moon-identicon.hash_text(name)
  let grid = @moon-identicon.grid_from_hash(seed)
  let svg = @moon-identicon.svg_for_grid(grid, "112233")
  let filled = @moon-identicon.filled_cells(grid)
  assert_eq(count_occurrences(svg, "<rect "), filled + 1)
  assert_eq(count_occurrences(svg, "fill=\"#112233\""), filled)
  assert_true(svg.contains("</svg>"))
}

///|
test "render_svg is deterministic and distinguishes names" {
  let a1 = @moon-identicon.render_svg("alice")
  let a2 = @moon-identicon.render_svg("alice")
  let b = @moon-identicon.render_svg("bob")
  assert_eq(a1, a2)
  assert_true(a1 != b)
}

///|
test "cell and margin change the output size" {
  let svg = @moon-identicon.render_svg("x", cell=20, margin=0)
  assert_true(svg.contains("width=\"100\""))
  assert_true(svg.contains("height=\"100\""))
}

///|
test "shape and custom background are applied safely" {
  let rounded = @moon-identicon.render_svg(
    "alice",
    bg="#102030",
    shape=@moon-identicon.Shape::Rounded,
  )
  assert_true(rounded.contains("fill=\"#102030\""))
  assert_true(rounded.contains("<clipPath id=\"clip\">"))
  assert_true(rounded.contains("rx=\""))
  let circle = @moon-identicon.render_svg(
    "alice",
    bg="invalid-color",
    shape=@moon-identicon.Shape::Circle,
  )
  assert_true(circle.contains("fill=\"#f4f4f4\""))
  assert_true(circle.contains("<circle "))
}

///|
test "render_svg supports 7x7 grid size" {
  let svg = @moon-identicon.render_svg("alice", cell=10, margin=1, grid_size=7)
  assert_true(svg.contains("width=\"90\""))
  assert_true(svg.contains("height=\"90\""))
}
