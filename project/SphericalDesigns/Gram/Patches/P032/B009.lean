import SphericalDesigns.Gram.Patches.P032.Inputs

namespace SphericalDesigns.Construction.Gram.P032.B009
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "AAAiXMH78kGslDWe"),
  Int.ofNat (wideNat% "Avf0M6ifNAZQ")]
noncomputable def vals1 : Array ℤ := #[
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-324]?).getD 0

theorem f324 : getLine false 324 = Patch.fold 324 (patch.overlap 324) (data false) := by decide +kernel
theorem t324 : getLine true 324 = Patch.fold 324 (patch.overlap 324) (data true) := by decide +kernel
theorem line324 : patch.ready bank getLine 324 1 := Patch.one prepared f324 t324

theorem f325 : getLine false 325 = Patch.fold 325 (patch.overlap 325) (data false) := by decide +kernel
theorem t325 : getLine true 325 = Patch.fold 325 (patch.overlap 325) (data true) := by decide +kernel
theorem line325 : patch.ready bank getLine 325 1 := Patch.one prepared f325 t325
theorem done : patch.ready bank getLine 324 2 :=
  (Patch.append line324 line325)
end
end SphericalDesigns.Construction.Gram.P032.B009
