///|
/// One diagnostic per repeated name, even when it occurs three times.
fn unique_ids(
  side : String,
  values : Array[String],
  notes : Array[String],
) -> Array[String] {
  let unique : Array[String] = []
  let repeated : Array[String] = []
  for value in values {
    if !unique.contains(value) {
      unique.push(value)
    } else if !repeated.contains(value) {
      repeated.push(value)
      notes.push("duplicate in \{side}: \{value}")
    }
  }
  unique
}

///|
/// The prototype takes non-empty, pre-split ASCII designators.
/// Match exactly before looking for case hints. Never modify the input.
pub fn compare_ids(bom : Array[String], cpl : Array[String]) -> Array[String] {
  let notes : Array[String] = []
  let parts = unique_ids("BOM", bom, notes)
  let places = unique_ids("CPL", cpl, notes)
  let left = parts.filter(id => !places.contains(id))
  let right = places.filter(id => !parts.contains(id))
  let paired : Array[String] = []
  for id in left {
    let key = id.to_upper()
    let alternatives = right.filter(other => other.to_upper() == key)
    // Never invent a one-to-one match if either side is ambiguous.
    if alternatives.length() == 1 &&
      left.filter(other => other.to_upper() == key).length() == 1 {
      let other = alternatives[0]
      notes.push("check case: BOM \{id}, CPL \{other}")
      paired.push(other)
    } else {
      notes.push("BOM only: \{id}")
    }
  }
  for id in right {
    if !paired.contains(id) {
      notes.push("CPL only: \{id}")
    }
  }
  notes
}
