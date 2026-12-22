///|
test "hash_text is deterministic" {
  assert_eq(
    @moon-identicon.hash_text("alice"),
    @moon-identicon.hash_text("alice"),
  )
}

///|
test "different inputs hash differently" {
  assert_true(
    @moon-identicon.hash_text("alice") != @moon-identicon.hash_text("bob"),
  )
  assert_true(@moon-identicon.hash_text("") != @moon-identicon.hash_text("a"))
}

///|
test "non-ascii input hashes deterministically" {
  assert_eq(
    @moon-identicon.hash_text("你好"),
    @moon-identicon.hash_text("你好"),
  )
  assert_true(
    @moon-identicon.hash_text("你好") != @moon-identicon.hash_text("世界"),
  )
}
