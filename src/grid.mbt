///|
/// Count the turned-on cells in a bitmap.
pub fn filled_cells(grid : Array[Array[Bool]]) -> Int32 {
  let mut n = 0
  for row in grid {
    for cell in row {
      if cell {
        n = n + 1
      }
    }
  }
  n
}

///|
/// Build a 5x5 identicon bitmap from `seed`.
///
/// The left half (columns 0..=2, 15 bits total) is read from the low bits
/// of the seed and mirrored to columns 4..=2, which gives the familiar
/// symmetric silhouette. A seed whose bitmap would be empty gets its
/// centre cell turned on so an avatar is never blank.
pub fn grid_from_hash(seed : Int32) -> Array[Array[Bool]] {
  let rows : Array[Array[Bool]] = []
  let mut r = 0
  while r < 5 {
    let row : Array[Bool] = Array::make(5, false)
    let mut c = 0
    while c < 3 {
      let bit = r * 3 + c
      let on = ((seed >> bit) & 1) != 0
      row[c] = on
      row[4 - c] = on
      c = c + 1
    }
    rows.push(row)
    r = r + 1
  }
  if filled_cells(rows) == 0 {
    rows[2][2] = true
  }
  rows
}
