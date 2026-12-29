///|
test "grid is 5 by 5" {
  let grid = @moon_identicon.grid_from_hash(@moon_identicon.hash_text("alice"))
  assert_eq(grid.length(), 5)
  for row in grid {
    assert_eq(row.length(), 5)
  }
}

///|
test "grid mirrors around the centre column" {
  let grid = @moon_identicon.grid_from_hash(@moon_identicon.hash_text("bob"))
  for r in 0..<5 {
    for c in 0..<5 {
      assert_eq(grid[r][c], grid[r][4 - c])
    }
  }
}

///|
test "empty seed still produces a visible avatar" {
  let grid = @moon_identicon.grid_from_hash(0)
  assert_eq(@moon_identicon.filled_cells(grid), 1)
  assert_true(grid[2][2])
}

///|
test "7x7 grid has expected dimensions and horizontal symmetry" {
  let seed = @moon_identicon.hash_text("moonbit-7x7")
  let grid = @moon_identicon.grid_from_hash_sized(seed, 7)
  assert_eq(grid.length(), 7)
  for r in 0..<7 {
    assert_eq(grid[r].length(), 7)
    for c in 0..<7 {
      assert_eq(grid[r][c], grid[r][6 - c])
    }
  }
}

///|
test "7x7 empty seed turns on the centre cell" {
  let grid = @moon_identicon.grid_from_hash_sized(0, 7)
  assert_eq(@moon_identicon.filled_cells(grid), 1)
  assert_true(grid[3][3])
}
