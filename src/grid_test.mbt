///|
test "grid is 5 by 5" {
  let grid = @moon-identicon.grid_from_hash(@moon-identicon.hash_text("alice"))
  assert_eq(grid.length(), 5)
  for row in grid {
    assert_eq(row.length(), 5)
  }
}

///|
test "grid mirrors around the centre column" {
  let grid = @moon-identicon.grid_from_hash(@moon-identicon.hash_text("bob"))
  for r in 0..<5 {
    for c in 0..<5 {
      assert_eq(grid[r][c], grid[r][4 - c])
    }
  }
}

///|
test "empty seed still produces a visible avatar" {
  let grid = @moon-identicon.grid_from_hash(0)
  assert_eq(@moon-identicon.filled_cells(grid), 1)
  assert_true(grid[2][2])
}
