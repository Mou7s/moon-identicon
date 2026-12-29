///|
test "hash_text is deterministic" {
  assert_eq(
    @moon_identicon.hash_text("alice"),
    @moon_identicon.hash_text("alice"),
  )
}

///|
test "different inputs hash differently" {
  assert_true(
    @moon_identicon.hash_text("alice") != @moon_identicon.hash_text("bob"),
  )
  assert_true(@moon_identicon.hash_text("") != @moon_identicon.hash_text("a"))
}

///|
test "non-ascii input hashes deterministically" {
  assert_eq(
    @moon_identicon.hash_text("你好"),
    @moon_identicon.hash_text("你好"),
  )
  assert_true(
    @moon_identicon.hash_text("你好") != @moon_identicon.hash_text("世界"),
  )
}
