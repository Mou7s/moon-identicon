///|
/// Golden-vector and boundary tests verifying byte-for-byte determinism
/// across all MoonBit compilation targets (wasm-gc, wasm, js, native).

///|
test "golden vector: alice 5x5 hash, colour and cell count" {
  let seed = @moon-identicon.hash_text("alice")
  assert_eq(seed, -2027809817)
  let fill = @moon-identicon.rgb_hex(@moon-identicon.color_from_hash(seed))
  assert_eq(fill, "e2843c")
  let grid = @moon-identicon.grid_from_hash(seed)
  assert_eq(@moon-identicon.filled_cells(grid), 15)
}

///|
test "golden vector: mou7s and Mou7s 5x5 / 7x7 outputs" {
  let lower_seed = @moon-identicon.hash_text("mou7s")
  assert_eq(lower_seed, 1607172178)
  assert_eq(
    @moon-identicon.rgb_hex(@moon-identicon.color_from_hash(lower_seed)),
    "b890df",
  )
  assert_eq(
    @moon-identicon.filled_cells(@moon-identicon.grid_from_hash(lower_seed)),
    6,
  )
  assert_eq(
    @moon-identicon.filled_cells(
      @moon-identicon.grid_from_hash_sized(lower_seed, 7),
    ),
    22,
  )
  let upper_seed = @moon-identicon.hash_text("Mou7s")
  assert_eq(upper_seed, 835060466)
  assert_eq(
    @moon-identicon.rgb_hex(@moon-identicon.color_from_hash(upper_seed)),
    "8e30b0",
  )
  assert_eq(
    @moon-identicon.filled_cells(@moon-identicon.grid_from_hash(upper_seed)),
    11,
  )
}

///|
test "boundary: empty and long inputs render valid SVGs and data URIs" {
  let empty_svg = @moon-identicon.render_svg("")
  assert_true(empty_svg.has_prefix("<svg "))
  assert_true(empty_svg.contains("</svg>"))
  let empty_init = @moon-identicon.render_initials_svg("")
  assert_true(empty_init.contains(">?</text>"))
  let mut long_text = ""
  for _ in 0..<64 {
    long_text = long_text + "moonbit-"
  }
  let uri1 = @moon-identicon.render_data_uri(long_text)
  let uri2 = @moon-identicon.render_data_uri(long_text)
  assert_eq(uri1, uri2)
  assert_true(uri1.has_prefix("data:image/svg+xml;utf8,%3Csvg"))
}

///|
test "boundary: unicode, CJK and emoji inputs are deterministic" {
  let s1 = @moon-identicon.render_initials_svg("月兔")
  let s2 = @moon-identicon.render_initials_svg("月兔")
  assert_eq(s1, s2)
  assert_true(s1.contains(">月</text>"))
  let emoji = @moon-identicon.render_svg("🚀 MoonBit 2026")
  assert_true(emoji.has_prefix("<svg "))
  assert_true(emoji.contains("</svg>"))
}

///|
test "security: XML and attribute injection attempts are sanitised" {
  let xss_svg = @moon-identicon.render_svg("alice", bg="\" onload=\"alert(1)")
  assert_true(xss_svg.contains("fill=\"#f4f4f4\""))
  assert_true(!xss_svg.contains("onload"))
  let xss_init = @moon-identicon.render_initials_svg(
    "<script>alert(1)</script>",
  )
  assert_true(!xss_init.contains("<script>"))
  assert_true(xss_init.contains("</svg>"))
}

///|
test "clamping: out-of-range grid_size and max_chars fall back cleanly" {
  let small = @moon-identicon.grid_from_hash_sized(42, 2)
  assert_eq(small.length(), 5)
  let large = @moon-identicon.grid_from_hash_sized(42, 99)
  assert_eq(large.length(), 7)
  assert_eq(@moon-identicon.initials_label("Alice Bob Carol", max_chars=0), "A")
  assert_eq(
    @moon-identicon.initials_label("Alice Bob Carol", max_chars=9),
    "AB",
  )
}
