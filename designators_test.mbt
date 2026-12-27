///|
test "order is irrelevant, including empty input" {
  assert_eq(@bom_cpl_lint.compare_ids(["R1", "C2"], ["C2", "R1"]), [])
  assert_eq(@bom_cpl_lint.compare_ids([], []), [])
}

///|
test "a synthetic board has four review notes" {
  let bom = ["R1", "R2", "R2", "C1", "J1"]
  let cpl = ["R1", "R2", "c1", "D3"]
  assert_eq(@bom_cpl_lint.compare_ids(bom, cpl), [
    "duplicate in BOM: R2", "check case: BOM C1, CPL c1", "BOM only: J1", "CPL only: D3",
  ])
}

///|
test "CPL repetition is reported once and never cancels a missing part" {
  assert_eq(@bom_cpl_lint.compare_ids(["R1", "R2"], ["R2", "R2", "R2"]), [
    "duplicate in CPL: R2", "BOM only: R1",
  ])
}

///|
test "ambiguous case variants stay separate" {
  assert_eq(@bom_cpl_lint.compare_ids(["LED1", "Led1"], ["led1"]), [
    "BOM only: LED1", "BOM only: Led1", "CPL only: led1",
  ])
}

///|
test "exact pairs are removed before looking for suggestions" {
  assert_eq(@bom_cpl_lint.compare_ids(["R1"], ["r1", "R1"]), ["CPL only: r1"])
  assert_eq(@bom_cpl_lint.compare_ids(["R01"], ["R1"]), [
    "BOM only: R01", "CPL only: R1",
  ])
}
