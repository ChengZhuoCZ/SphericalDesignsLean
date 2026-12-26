import SphericalDesigns.Gram.Patches.P049.Inputs

namespace SphericalDesigns.Construction.Gram.P049.B047
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "VOB1LojjNFocVHaLNn6L"),
  Int.ofNat (wideNat% "FBGkFI2zyYD0vjNLoAAA")]
noncomputable def vals1 : Array ℤ := #[
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-1692]?).getD 0

theorem f1692 : getLine false 1692 = Patch.fold 1692 (patch.overlap 1692) (data false) := by decide +kernel
theorem t1692 : getLine true 1692 = Patch.fold 1692 (patch.overlap 1692) (data true) := by decide +kernel
theorem line1692 : patch.ready bank getLine 1692 1 := Patch.one prepared f1692 t1692

theorem f1693 : getLine false 1693 = Patch.fold 1693 (patch.overlap 1693) (data false) := by decide +kernel
theorem t1693 : getLine true 1693 = Patch.fold 1693 (patch.overlap 1693) (data true) := by decide +kernel
theorem line1693 : patch.ready bank getLine 1693 1 := Patch.one prepared f1693 t1693
theorem done : patch.ready bank getLine 1692 2 :=
  (Patch.append line1692 line1693)
end
end SphericalDesigns.Construction.Gram.P049.B047
