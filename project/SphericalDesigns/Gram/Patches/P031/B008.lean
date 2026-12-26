import SphericalDesigns.Gram.Patches.P031.Inputs

namespace SphericalDesigns.Construction.Gram.P031.B008
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "nMCIGDeGlz+/")]
noncomputable def vals1 : Array ℤ := #[
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-288]?).getD 0

theorem f288 : getLine false 288 = Patch.fold 288 (patch.overlap 288) (data false) := by decide +kernel
theorem t288 : getLine true 288 = Patch.fold 288 (patch.overlap 288) (data true) := by decide +kernel
theorem line288 : patch.ready bank getLine 288 1 := Patch.one prepared f288 t288
theorem done : patch.ready bank getLine 288 1 :=
  line288
end
end SphericalDesigns.Construction.Gram.P031.B008
