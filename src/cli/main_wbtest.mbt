///|
test "parse_args defaults for basic input" {
  match parse_args(["moon-identicon", "alice"]) {
    Ok(cfg) => {
      assert_eq(cfg.text, "alice")
      assert_eq(cfg.initials, false)
      assert_eq(cfg.cell, 40)
      assert_eq(cfg.margin, 1)
      assert_eq(cfg.grid_size, 5)
      assert_true(cfg.shape == @lib.Shape::Square)
      assert_eq(cfg.data_uri, false)
    }
    Err(msg) => fail("unexpected error: \{msg}")
  }
}

///|
test "parse_args handles all flags and renders expected output" {
  let args = [
    "moon-identicon", "--size", "20", "--margin", "0", "--shape", "circle", "--grid",
    "7", "--bg", "#102030", "--data-uri", "mou7s",
  ]
  match parse_args(args) {
    Ok(cfg) => {
      let out = render_with_config(cfg)
      assert_true(out.has_prefix("data:image/svg+xml;utf8,%3Csvg"))
      assert_true(out.contains("width%3D%22140%22") || out.contains("140"))
      assert_true(out.contains("102030"))
      assert_true(out.contains("circle"))
    }
    Err(msg) => fail("unexpected error: \{msg}")
  }
}

///|
test "parse_args joins multi-word positional text for initials" {
  match parse_args(["moon-identicon", "--initials", "Alice", "Smith"]) {
    Ok(cfg) => {
      let svg = render_with_config(cfg)
      assert_true(svg.contains(">AS</text>"))
    }
    Err(msg) => fail("unexpected error: \{msg}")
  }
}

///|
test "parse_args rejects invalid options" {
  assert_true(parse_args(["moon-identicon", "--unknown", "x"]) is Err(_))
  assert_true(parse_args(["moon-identicon", "--grid", "9", "x"]) is Err(_))
  assert_true(parse_args(["moon-identicon", "--shape", "hex", "x"]) is Err(_))
  assert_true(parse_args(["moon-identicon", "--size", "0", "x"]) is Err(_))
  assert_true(parse_args(["moon-identicon", "--margin"]) is Err(_))
}
