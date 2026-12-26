import SphericalDesigns.Gram.Patches.P018.Inputs

namespace SphericalDesigns.Construction.Gram.P018.B004
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "AFO8q0A43cYS")]
noncomputable def vals1 : Array ℤ := #[
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-144]?).getD 0

theorem f144 : getLine false 144 = Patch.fold 144 (patch.overlap 144) (data false) := by decide +kernel
theorem t144 : getLine true 144 = Patch.fold 144 (patch.overlap 144) (data true) := by decide +kernel
theorem line144 : patch.ready bank getLine 144 1 := Patch.one prepared f144 t144
theorem done : patch.ready bank getLine 144 1 :=
  line144
end
end SphericalDesigns.Construction.Gram.P018.B004
