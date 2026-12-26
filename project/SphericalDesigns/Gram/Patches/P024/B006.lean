import SphericalDesigns.Gram.Patches.P024.Inputs

namespace SphericalDesigns.Construction.Gram.P024.B006
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "ACNsm/0OsiP8yhO6AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACQ67JseMYgCKoP3RD"),
  Int.ofNat (wideNat% "AAADoqoqpfYnxv1mAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAyJEtjx0j+yYfVTp"),
  Int.ofNat (wideNat% "AAIS4B6LrfuG3vOk"),
  Int.ofNat (wideNat% "J8IlPkfFcyQu")]
noncomputable def vals1 : Array ℤ := #[
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-216]?).getD 0

theorem f216 : getLine false 216 = Patch.fold 216 (patch.overlap 216) (data false) := by decide +kernel
theorem t216 : getLine true 216 = Patch.fold 216 (patch.overlap 216) (data true) := by decide +kernel
theorem line216 : patch.ready bank getLine 216 1 := Patch.one prepared f216 t216

theorem f217 : getLine false 217 = Patch.fold 217 (patch.overlap 217) (data false) := by decide +kernel
theorem t217 : getLine true 217 = Patch.fold 217 (patch.overlap 217) (data true) := by decide +kernel
theorem line217 : patch.ready bank getLine 217 1 := Patch.one prepared f217 t217

theorem f218 : getLine false 218 = Patch.fold 218 (patch.overlap 218) (data false) := by decide +kernel
theorem t218 : getLine true 218 = Patch.fold 218 (patch.overlap 218) (data true) := by decide +kernel
theorem line218 : patch.ready bank getLine 218 1 := Patch.one prepared f218 t218

theorem f219 : getLine false 219 = Patch.fold 219 (patch.overlap 219) (data false) := by decide +kernel
theorem t219 : getLine true 219 = Patch.fold 219 (patch.overlap 219) (data true) := by decide +kernel
theorem line219 : patch.ready bank getLine 219 1 := Patch.one prepared f219 t219
theorem done : patch.ready bank getLine 216 4 :=
  (Patch.append (Patch.append line216 line217) (Patch.append line218 line219))
end
end SphericalDesigns.Construction.Gram.P024.B006
