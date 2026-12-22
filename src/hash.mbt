///|
/// Deterministic 32-bit hash over the Unicode code points of `text`.
///
/// The mixing step is the classic FNV-1a prime, applied per code point
/// rather than per byte, so the result is identical on wasm, wasm-gc, js
/// and native targets and does not depend on a platform RNG. The same
/// input always yields the same avatar.
pub fn hash_text(text : String) -> Int32 {
  let mut hash : Int32 = -2128831035 // 0x811c9dc5
  for c in text {
    let code : Int32 = c.to_int()
    hash = hash ^ code
    hash = hash * 16777619
  }
  hash
}
