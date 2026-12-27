///|
test "initials_of picks and upper-cases the first letter or digit" {
  assert_eq(@moon-identicon.initials_of("alice"), "A")
  assert_eq(@moon-identicon.initials_of("Bob"), "B")
  assert_eq(@moon-identicon.initials_of("7lives"), "7")
  assert_eq(@moon-identicon.initials_of("  carol"), "C")
  assert_eq(@moon-identicon.initials_of(""), "?")
  assert_eq(@moon-identicon.initials_of("---"), "?")
  assert_eq(@moon-identicon.initials_of("你好"), "?")
}

///|
test "initials svg carries the label and the background" {
  let svg = @moon-identicon.render_initials_svg("Mou7s")
  assert_true(svg.contains(">M</text>"))
  assert_true(svg.contains("<svg "))
  assert_true(svg.contains("</svg>"))
}

///|
test "initials_label supports multi-word ASCII and Unicode text" {
  assert_eq(@moon-identicon.initials_label("Alice Smith"), "AS")
  assert_eq(@moon-identicon.initials_label("foo_bar-baz"), "FB")
  assert_eq(@moon-identicon.initials_label("Alice Smith", max_chars=1), "A")
  assert_eq(@moon-identicon.initials_label("你好世界"), "你")
  assert_eq(@moon-identicon.initials_label("   "), "?")
}

///|
test "escape_xml encodes reserved XML characters" {
  assert_eq(
    @moon-identicon.escape_xml("<a&\"b'>"),
    "&lt;a&amp;&quot;b&apos;&gt;",
  )
}

///|
test "initials svg supports circle shape and multi-word label" {
  let svg = @moon-identicon.render_initials_svg(
    "Alice Bob",
    shape=@moon-identicon.Shape::Circle,
  )
  assert_true(svg.contains(">AB</text>"))
  assert_true(svg.contains("<circle "))
}
