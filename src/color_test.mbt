///|
test "hsl primaries convert exactly" {
  assert_eq(@moon_identicon.hsl_to_rgb(0, 100, 50), (255, 0, 0))
  assert_eq(@moon_identicon.hsl_to_rgb(120, 100, 50), (0, 255, 0))
  assert_eq(@moon_identicon.hsl_to_rgb(240, 100, 50), (0, 0, 255))
}

///|
test "hue wraps around the colour wheel" {
  assert_eq(
    @moon_identicon.hsl_to_rgb(360, 100, 50),
    @moon_identicon.hsl_to_rgb(0, 100, 50),
  )
  assert_eq(
    @moon_identicon.hsl_to_rgb(-120, 100, 50),
    @moon_identicon.hsl_to_rgb(240, 100, 50),
  )
}

///|
test "rgb_hex formats and clamps channels" {
  assert_eq(@moon_identicon.rgb_hex((255, 0, 128)), "ff0080")
  assert_eq(@moon_identicon.rgb_hex((0, 0, 0)), "000000")
  assert_eq(@moon_identicon.rgb_hex((300, -5, 10)), "ff000a")
}

///|
test "color_from_hash stays in a readable range" {
  let seeds = [
    @moon_identicon.hash_text("alice"),
    @moon_identicon.hash_text("bob"),
    @moon_identicon.hash_text("carol"),
    @moon_identicon.hash_text(""),
  ]
  for seed in seeds {
    let (r, g, b) = @moon_identicon.color_from_hash(seed)
    assert_true(0 <= r && r <= 255)
    assert_true(0 <= g && g <= 255)
    assert_true(0 <= b && b <= 255)
  }
}
