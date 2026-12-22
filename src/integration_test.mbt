///|
/// End-to-end checks that tie the pipeline together the way a caller
/// would use it: text -> hash -> grid/colour -> SVG.
///
test "end-to-end: a name renders the same avatar every time" {
  let first = @moon-identicon.render_svg("mou7s@example.com")
  let second = @moon-identicon.render_svg("mou7s@example.com")
  assert_eq(first, second)
  assert_true(first.contains("<svg "))
  assert_true(first.contains("</svg>"))
}

///|
test "end-to-end: initials avatar is deterministic too" {
  let first = @moon-identicon.render_initials_svg("Mou7s")
  let second = @moon-identicon.render_initials_svg("Mou7s")
  assert_eq(first, second)
  assert_true(first != @moon-identicon.render_initials_svg("someone-else"))
}

///|
test "end-to-end: fill colour in the svg matches color_from_hash" {
  let seed = @moon-identicon.hash_text("alice")
  let fill = @moon-identicon.rgb_hex(@moon-identicon.color_from_hash(seed))
  let svg = @moon-identicon.render_svg("alice")
  assert_true(svg.contains("fill=\"#\{fill}\""))
}
