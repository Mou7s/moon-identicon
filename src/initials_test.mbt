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
