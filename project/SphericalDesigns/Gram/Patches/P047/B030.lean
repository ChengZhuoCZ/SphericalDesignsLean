import SphericalDesigns.Gram.Patches.P047.Inputs

namespace SphericalDesigns.Construction.Gram.P047.B030
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "AAAB991u37VbAmYBsuovcZcR"),
  Int.ofNat (wideNat% "PpHJ+0B1/ZDdvKXrh2hu")]
noncomputable def vals1 : Array ℤ := #[
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-1080]?).getD 0

theorem f1080 : getLine false 1080 = Patch.fold 1080 (patch.overlap 1080) (data false) := by decide +kernel
theorem t1080 : getLine true 1080 = Patch.fold 1080 (patch.overlap 1080) (data true) := by decide +kernel
theorem line1080 : patch.ready bank getLine 1080 1 := Patch.one prepared f1080 t1080

theorem f1081 : getLine false 1081 = Patch.fold 1081 (patch.overlap 1081) (data false) := by decide +kernel
theorem t1081 : getLine true 1081 = Patch.fold 1081 (patch.overlap 1081) (data true) := by decide +kernel
theorem line1081 : patch.ready bank getLine 1081 1 := Patch.one prepared f1081 t1081
theorem done : patch.ready bank getLine 1080 2 :=
  (Patch.append line1080 line1081)
end
end SphericalDesigns.Construction.Gram.P047.B030
