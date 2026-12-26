import SphericalDesigns.Gram.Patches.P036.Inputs

namespace SphericalDesigns.Construction.Gram.P036.B013
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "As0eAbBPXEOTa98X///////////////////////////////////////////////////////////////////////////////////////////////////////////9acw+uNgCGNh1XZd1j1cJ///////////////////////////////////////////////////////////////////////////////////////////////////////////q7XXV8Q484NnsjNSoPlZR"),
  Int.ofNat (wideNat% "AFqOjZMDm3ZoevuNI8ES///////////////////////////////////////////////////////////////////////////////////////////////////////////9J2dU+zVkr3yhbY6J/QJM"),
  Int.ofNat (wideNat% "AGIIuTx3PpIcYhAU////////////////////////////////////////////////////////////////////////////////////////////////////////////rqon8n1ljKFQuam5fblG"),
  Int.ofNat (wideNat% "AAraAFHByW3naA7uNUqE"),
  Int.ofNat (wideNat% "ABA/s4Lyhu7UkEAi")]
noncomputable def vals1 : Array ℤ := #[
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-468]?).getD 0

theorem f468 : getLine false 468 = Patch.fold 468 (patch.overlap 468) (data false) := by decide +kernel
theorem t468 : getLine true 468 = Patch.fold 468 (patch.overlap 468) (data true) := by decide +kernel
theorem line468 : patch.ready bank getLine 468 1 := Patch.one prepared f468 t468

theorem f469 : getLine false 469 = Patch.fold 469 (patch.overlap 469) (data false) := by decide +kernel
theorem t469 : getLine true 469 = Patch.fold 469 (patch.overlap 469) (data true) := by decide +kernel
theorem line469 : patch.ready bank getLine 469 1 := Patch.one prepared f469 t469

theorem f470 : getLine false 470 = Patch.fold 470 (patch.overlap 470) (data false) := by decide +kernel
theorem t470 : getLine true 470 = Patch.fold 470 (patch.overlap 470) (data true) := by decide +kernel
theorem line470 : patch.ready bank getLine 470 1 := Patch.one prepared f470 t470

theorem f471 : getLine false 471 = Patch.fold 471 (patch.overlap 471) (data false) := by decide +kernel
theorem t471 : getLine true 471 = Patch.fold 471 (patch.overlap 471) (data true) := by decide +kernel
theorem line471 : patch.ready bank getLine 471 1 := Patch.one prepared f471 t471

theorem f472 : getLine false 472 = Patch.fold 472 (patch.overlap 472) (data false) := by decide +kernel
theorem t472 : getLine true 472 = Patch.fold 472 (patch.overlap 472) (data true) := by decide +kernel
theorem line472 : patch.ready bank getLine 472 1 := Patch.one prepared f472 t472
theorem done : patch.ready bank getLine 468 5 :=
  (Patch.append (Patch.append line468 line469) (Patch.append line470 (Patch.append line471 line472)))
end
end SphericalDesigns.Construction.Gram.P036.B013
