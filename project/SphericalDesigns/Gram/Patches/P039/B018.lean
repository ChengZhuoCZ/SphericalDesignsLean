import SphericalDesigns.Gram.Patches.P039.Inputs

namespace SphericalDesigns.Construction.Gram.P039.B018
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "HudjOlJxOHHMi5NkMUcV")]
noncomputable def vals1 : Array ℤ := #[
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-648]?).getD 0

theorem f648 : getLine false 648 = Patch.fold 648 (patch.overlap 648) (data false) := by decide +kernel
theorem t648 : getLine true 648 = Patch.fold 648 (patch.overlap 648) (data true) := by decide +kernel
theorem line648 : patch.ready bank getLine 648 1 := Patch.one prepared f648 t648
theorem done : patch.ready bank getLine 648 1 :=
  line648
end
end SphericalDesigns.Construction.Gram.P039.B018
