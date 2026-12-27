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
/// Build a symmetric square identicon bitmap of size `size x size` from
/// `seed`. Supported sizes are 5 (default) and 7; any size <= 5 uses 5
/// and any size > 5 uses 7.
///
/// The left half (including the centre column) is read from the low bits
/// of `seed` and mirrored to the right half. A seed whose bitmap would
/// be empty gets its centre cell turned on so an avatar is never blank.
pub fn grid_from_hash_sized(seed : Int32, size : Int32) -> Array[Array[Bool]] {
  let n = if size <= 5 { 5 } else { 7 }
  let half = (n + 1) / 2
  let rows : Array[Array[Bool]] = []
  let mut r = 0
  while r < n {
    let row : Array[Bool] = Array::make(n, false)
    let mut c = 0
    while c < half {
      let bit = (r * half + c) % 31
      let on = ((seed >> bit) & 1) != 0
      row[c] = on
      row[n - 1 - c] = on
      c = c + 1
    }
    rows.push(row)
    r = r + 1
  }
  if filled_cells(rows) == 0 {
    let mid = n / 2
    rows[mid][mid] = true
  }
  rows
}

///|
/// Build a 5x5 identicon bitmap from `seed`.
///
/// The left half (columns 0..=2, 15 bits total) is read from the low bits
/// of the seed and mirrored to columns 4..=2, which gives the familiar
/// symmetric silhouette. A seed whose bitmap would be empty gets its
/// centre cell turned on so an avatar is never blank.
pub fn grid_from_hash(seed : Int32) -> Array[Array[Bool]] {
  grid_from_hash_sized(seed, 5)
}
