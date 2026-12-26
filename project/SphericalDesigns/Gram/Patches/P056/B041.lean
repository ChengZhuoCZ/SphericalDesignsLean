import SphericalDesigns.Gram.Patches.P056.Inputs

namespace SphericalDesigns.Construction.Gram.P056.B041
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "ulWKafQA+eBLxON0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADsSFUwfw1ZLifI5rZ4sha"),
  -Int.ofNat (wideNat% "0DLpkdj+jbBbCkfzDN4Y"),
  -Int.ofNat (wideNat% "LpVimn0APngS8TjdAAAA")]
noncomputable def vals1 : Array ℤ := #[
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-1476]?).getD 0

theorem f1476 : getLine false 1476 = Patch.fold 1476 (patch.overlap 1476) (data false) := by decide +kernel
theorem t1476 : getLine true 1476 = Patch.fold 1476 (patch.overlap 1476) (data true) := by decide +kernel
theorem line1476 : patch.ready bank getLine 1476 1 := Patch.one prepared f1476 t1476

theorem f1477 : getLine false 1477 = Patch.fold 1477 (patch.overlap 1477) (data false) := by decide +kernel
theorem t1477 : getLine true 1477 = Patch.fold 1477 (patch.overlap 1477) (data true) := by decide +kernel
theorem line1477 : patch.ready bank getLine 1477 1 := Patch.one prepared f1477 t1477

theorem f1478 : getLine false 1478 = Patch.fold 1478 (patch.overlap 1478) (data false) := by decide +kernel
theorem t1478 : getLine true 1478 = Patch.fold 1478 (patch.overlap 1478) (data true) := by decide +kernel
theorem line1478 : patch.ready bank getLine 1478 1 := Patch.one prepared f1478 t1478
theorem done : patch.ready bank getLine 1476 3 :=
  (Patch.append line1476 (Patch.append line1477 line1478))
end
end SphericalDesigns.Construction.Gram.P056.B041
