///|
fn abs_d(x : Double) -> Double {
  if x < 0.0 {
    -x
  } else {
    x
  }
}

///|
/// Convert HSL to 8-bit RGB. `h` is a hue in degrees (wraps around the
/// colour wheel, negatives included) and `s` / `l` are percentages that
/// are clamped to 0..=100.
pub fn hsl_to_rgb(h : Int32, s : Int32, l : Int32) -> (Int32, Int32, Int32) {
  let hue = (h % 360 + 360) % 360
  let sat = if s < 0 { 0 } else if s > 100 { 100 } else { s }
  let lig = if l < 0 { 0 } else if l > 100 { 100 } else { l }
  let sf : Double = sat.to_double() / 100.0
  let lf : Double = lig.to_double() / 100.0
  let c = (1.0 - abs_d(2.0 * lf - 1.0)) * sf
  let sector = hue / 60
  let frac : Double = hue.to_double() / 60.0 - sector.to_double()
  let x = c * (1.0 - abs_d(2.0 * frac - 1.0))
  let r1 = if sector == 0 {
    c
  } else if sector == 1 {
    x
  } else if sector == 2 {
    0.0
  } else if sector == 3 {
    0.0
  } else if sector == 4 {
    x
  } else {
    c
  }
  let g1 = if sector == 0 {
    x
  } else if sector == 1 {
    c
  } else if sector == 2 {
    c
  } else if sector == 3 {
    x
  } else if sector == 4 {
    0.0
  } else {
    0.0
  }
  let b1 = if sector == 0 {
    0.0
  } else if sector == 1 {
    0.0
  } else if sector == 2 {
    x
  } else if sector == 3 {
    c
  } else if sector == 4 {
    c
  } else {
    x
  }
  let m = lf - c / 2.0
  let r = ((r1 + m) * 255.0 + 0.5).to_int()
  let g = ((g1 + m) * 255.0 + 0.5).to_int()
  let b = ((b1 + m) * 255.0 + 0.5).to_int()
  (r, g, b)
}

///|
/// Pick a fill colour from a hash. Hue uses one byte, saturation stays in
/// 55..=75% and lightness in 42..=72%, which keeps the coloured cells
/// readable against the light background in both light and dark page
/// contexts.
pub fn color_from_hash(seed : Int32) -> (Int32, Int32, Int32) {
  let hue = ((seed >> 16) & 0xFF) * 360 / 256
  let sat = 55 + ((seed >> 8) & 0x1F) % 21
  let lig = 42 + ((seed >> 24) & 0x0F) * 2
  hsl_to_rgb(hue, sat, lig)
}

///|
/// Format an RGB triple as six lowercase hex digits, clamping each
/// channel into 0..=255.
pub fn rgb_hex(rgb : (Int32, Int32, Int32)) -> String {
  let digits = "0123456789abcdef".to_array()
  let out : Array[Char] = []
  let channels : Array[Int32] = [rgb.0, rgb.1, rgb.2]
  for v in channels {
    let clamped = if v < 0 { 0 } else if v > 255 { 255 } else { v }
    out.push(digits[clamped / 16 % 16])
    out.push(digits[clamped % 16])
  }
  String::from_array(out)
}
