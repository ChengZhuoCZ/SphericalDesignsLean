import SphericalDesigns.Gram.Patches.P016.Inputs

namespace SphericalDesigns.Construction.Gram.P016.B002
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "Aaylxx4SH+8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAatQFtOqZgrDwiAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEYH15VhjKFEmuNgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjfEIz2/5VPv1zaNV"),
  -Int.ofNat (wideNat% "Byh7A4Qin9pAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA9INXiozViH7M0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAKRqvK/Sg3XN6Yr4"),
  -Int.ofNat (wideNat% "AANE37leVvukAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAL5J540CmZuNAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB1GaFgwewDrvUN"),
  -Int.ofNat (wideNat% "AA0e0qvH9ijeAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAZKQ42/9b5N8G"),
  -Int.ofNat (wideNat% "AAAF9OhClRsDAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAE4i+rUSe5hb"),
  -Int.ofNat (wideNat% "AAAVgb+006hC"),
  -Int.ofNat (wideNat% "B1WGiVaF")]
noncomputable def vals1 : Array ℤ := #[
  -Int.ofNat (wideNat% "ABBpm7+QcHyDAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAwqizM7FykBkwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAKxRuoLM8wFGUSE"),
  -Int.ofNat (wideNat% "AAAEcAerevmXAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAI6hIDbFtWF/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABpOdFYs0+PhVP"),
  -Int.ofNat (wideNat% "AAAfCOD13vFPAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUc0l2onXj3O"),
  -Int.ofNat (wideNat% "CFSJrhDZAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADrSeCeB7xC"),
  -Int.ofNat (wideNat% "NOXvfwPE"),
  -Int.ofNat (wideNat% "AAlk+gAT"),
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-72]?).getD 0

theorem f72 : getLine false 72 = Patch.fold 72 (patch.overlap 72) (data false) := by decide +kernel
theorem t72 : getLine true 72 = Patch.fold 72 (patch.overlap 72) (data true) := by decide +kernel
theorem line72 : patch.ready bank getLine 72 1 := Patch.one prepared f72 t72

theorem f73 : getLine false 73 = Patch.fold 73 (patch.overlap 73) (data false) := by decide +kernel
theorem t73 : getLine true 73 = Patch.fold 73 (patch.overlap 73) (data true) := by decide +kernel
theorem line73 : patch.ready bank getLine 73 1 := Patch.one prepared f73 t73

theorem f74 : getLine false 74 = Patch.fold 74 (patch.overlap 74) (data false) := by decide +kernel
theorem t74 : getLine true 74 = Patch.fold 74 (patch.overlap 74) (data true) := by decide +kernel
theorem line74 : patch.ready bank getLine 74 1 := Patch.one prepared f74 t74

theorem f75 : getLine false 75 = Patch.fold 75 (patch.overlap 75) (data false) := by decide +kernel
theorem t75 : getLine true 75 = Patch.fold 75 (patch.overlap 75) (data true) := by decide +kernel
theorem line75 : patch.ready bank getLine 75 1 := Patch.one prepared f75 t75

theorem f76 : getLine false 76 = Patch.fold 76 (patch.overlap 76) (data false) := by decide +kernel
theorem t76 : getLine true 76 = Patch.fold 76 (patch.overlap 76) (data true) := by decide +kernel
theorem line76 : patch.ready bank getLine 76 1 := Patch.one prepared f76 t76

theorem f77 : getLine false 77 = Patch.fold 77 (patch.overlap 77) (data false) := by decide +kernel
theorem t77 : getLine true 77 = Patch.fold 77 (patch.overlap 77) (data true) := by decide +kernel
theorem line77 : patch.ready bank getLine 77 1 := Patch.one prepared f77 t77

theorem f78 : getLine false 78 = Patch.fold 78 (patch.overlap 78) (data false) := by decide +kernel
theorem t78 : getLine true 78 = Patch.fold 78 (patch.overlap 78) (data true) := by decide +kernel
theorem line78 : patch.ready bank getLine 78 1 := Patch.one prepared f78 t78
theorem done : patch.ready bank getLine 72 7 :=
  (Patch.append (Patch.append line72 (Patch.append line73 line74)) (Patch.append (Patch.append line75 line76) (Patch.append line77 line78)))
end
end SphericalDesigns.Construction.Gram.P016.B002
