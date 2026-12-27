///|
/// Synthetic assembly references only. No file or network access.
fn main {
  let bom = ["R1", "R2", "R2", "C1", "J1"]
  let cpl = ["R1", "R2", "c1", "D3"]
  for finding in @refs.compare_ids(bom, cpl) {
    println(finding)
  }
}
