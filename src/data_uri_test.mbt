///|
test "to_data_uri encodes SVG safely into a utf8 data URI" {
  let uri = @moon-identicon.to_data_uri("<svg fill=\"#abc\">100%</svg>")
  assert_true(uri.has_prefix("data:image/svg+xml;utf8,"))
  assert_true(uri.contains("%3Csvg"))
  assert_true(uri.contains("%23abc"))
  assert_true(uri.contains("%25"))
  assert_true(!uri.contains("<"))
  assert_true(!uri.contains("#"))
}

///|
test "render_data_uri is deterministic" {
  let a = @moon-identicon.render_data_uri("alice")
  let b = @moon-identicon.render_data_uri("alice")
  assert_eq(a, b)
  assert_true(a.has_prefix("data:image/svg+xml;utf8,%3Csvg"))
}
