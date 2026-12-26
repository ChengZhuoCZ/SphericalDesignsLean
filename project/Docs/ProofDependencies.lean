import Lean.Util.CollectAxioms
import Lean.Util.Path

/-!
Read the kernel declarations used by the integer theorem, following both
types and values with the traversal underlying Lean's #print axioms.
This checks syntactic dependencies, not the necessity of particular lemmas.
The second pass starts from *every* theorem in the local import closure of the
default target. This file uses no project elaborator and proves nothing in the
library. Its diagnostic output is supplementary to building and kernel replay.
-/
open Lean

private def target := `SphericalDesigns.equal_weight_spherical_designs

private def localModule (n : Name) : Bool :=
  [`SphericalDesigns, `FixedPointTheorems, `SpinShell, `DenseReaders].contains n.getRoot

private def requireUsed (seen : NameSet) (n : Name) : IO Unit := do
  unless seen.contains n do throw <| .userError s!"missing from {target}: {n}"

private def checkAxioms (scope : String) (s : CollectAxioms.State) : IO Unit := do
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  unless s.axioms.size == allowed.size && allowed.all (s.axioms.contains ·) do
    throw <| .userError s!"unexpected axioms for {scope}: {s.axioms}"
  IO.println s!"{scope} axioms {s.axioms}"

private def checkCoverage (seen : NameSet) : IO Unit := do
  for n in [`SphericalDesigns.manuscriptClaim, `SphericalDesigns.squareDesign_through_125,
      `SphericalDesigns.squareDesign_middle, `SphericalDesigns.squareDesign_from_999,
      `brouwer_fixed_point, `SphericalDesigns.Orbits.correct,
      `SphericalDesigns.Dense.allFinite, `SphericalDesigns.Dense.Ready.frame,
      `SphericalDesigns.Dense.Ready.correct, `SphericalDesigns.Dense.Layout.shifted_inj,
      `SphericalDesigns.Dense.harmonic_zero, `SphericalDesigns.signed_taylor_sample_lower,
      `SphericalDesigns.Construction.Arc.Row.compare,
      `SphericalDesigns.Construction.Triangle.matrices,
      `SphericalDesigns.Mask.Tail.retained_true_coercivity,
      `SphericalDesigns.Mask.Tail.priced_cap_site, `SphericalDesigns.Mask.Tail.cap_population,
      `SphericalDesigns.Mask.Tail.signed_cap_sum, `SphericalDesigns.Mask.Tail.all_signed_lower,
      `SphericalDesigns.Construction.Dual.verified, `SphericalDesigns.Construction.Dual.sum_root,
      `SphericalDesigns.Construction.Dual.two_poles,
      `SphericalDesigns.Construction.Dual.combined_radius,
      `SphericalDesigns.Construction.Motion.product,
      `SphericalDesigns.Construction.Bridge.design,
      `SphericalDesigns.Construction.Window.complete] do
    requireUsed seen n
    IO.println s!"visited {n}"
  requireUsed seen `SphericalDesigns.degree_one
  requireUsed seen `SphericalDesigns.DegreeTwo.exists_nine
  for t in [3:10] do
    requireUsed seen s!"SphericalDesigns.Polar.degree{t}".toName
  for t in [10:126] do
    let d := if t < 100 then s!"0{t}" else toString t
    requireUsed seen s!"SphericalDesigns.Orbits.Degree{d}.design".toName
  IO.println "degrees 1..9 and 10..125 checked individually"
  for last in [200,300,375,425,475,550,601,655,710,755,804,845,880,910,940,972,999] do
    requireUsed seen s!"SphericalDesigns.Dense.U{last}".toName
  for L in [127:1000] do
    for part in ["done","geometry","sizeE","sizeO","even","odd","polyE","polyO",
        "moments","first","rows"] do
      requireUsed seen s!"SphericalDesigns.Dense.C{L}.{part}".toName
    for p in [0:2] do
      for part in ["fits","update","row0"] do
        requireUsed seen s!"SphericalDesigns.Dense.Q{L}{p}.{part}".toName
    requireUsed seen s!"SphericalDesigns.Dense.Q{L}1.certified".toName
  IO.println "L 127..999 checked individually, 17 spans, 873 charts, 1746 parity inputs"
  for i in [0:25] do
    let d := if i < 10 then s!"0{i}" else toString i
    requireUsed seen s!"SphericalDesigns.Construction.Projector.V{d}.full".toName
  IO.println "uniform latitude cells 00..24 checked individually"

private def isRow (n : Name) : Bool :=
  match n with
  | .str (.str ns q) row => ns == `SphericalDesigns.Dense && q.startsWith "Q" &&
      row.startsWith "row" && (row.drop 3).toNat?.isSome
  | _ => false

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `SphericalDesigns}] {} (loadExts := false)
  let some (.thmInfo _) := env.checked.get.find? target
    | throw <| .userError s!"theorem not found: {target}"
  let (_, s) := ((CollectAxioms.collect target).run env).run {}
  checkAxioms target.toString s
  checkCoverage s.visited
  let mut nModules := 0
  let mut nLocal := 0
  let mut nTheorems := 0
  let mut nRows := 0
  let mut theorems := #[]
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless localModule mod do continue
    let mut used := false
    for c in data.constants do
      let reached := s.visited.contains c.name
      if reached then
        if c.isUnsafe || c.isPartial then throw <| .userError s!"nonlogical dependency: {c.name}"
        used := true
        nLocal := nLocal + 1
      if let .thmInfo _ := c then
        theorems := theorems.push c.name
        if reached then nTheorems := nTheorems + 1
        if mod.getPrefix == `SphericalDesigns.Dense.Inputs && isRow c.name then
          requireUsed s.visited c.name
          nRows := nRows + 1
    if used then nModules := nModules + 1
  IO.println s!"{target} local modules {nModules}, declarations {nLocal}, theorems {nTheorems}"
  unless nRows ≥ 1746 do throw <| .userError s!"incomplete row scan: {nRows}"
  IO.println s!"visited all {nRows} named Dense input row proofs"
  let (_, all) := ((theorems.forM CollectAxioms.collect).run env).run s
  for n in all.visited do
    unless (env.checked.get.find? n).isSome do throw <| .userError s!"unresolved name: {n}"
  checkAxioms s!"all {theorems.size} local theorems" all
