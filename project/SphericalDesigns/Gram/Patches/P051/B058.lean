import SphericalDesigns.Gram.Patches.P051.Inputs

namespace SphericalDesigns.Construction.Gram.P051.B058
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "AAAQco8v7JvJcupH1jcuAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA6ClR/jmqnoEQHwfnwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC10c1VckSA9xkwffr8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAJRtQFrqy7VUpbyyVsn"),
  Int.ofNat (wideNat% "AAAEbOnqQfjny89f+0JNAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAS3k6WKwLLH6aX3A3EAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA9m7MLo3gmQZa27G4PAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADAryGGj1foEH1soYtZ"),
  Int.ofNat (wideNat% "AAAFUDpwqcdJrAkaT/TQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAASvxpP+THLAPK060GoAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA6uvKz201326oSQe88"),
  Int.ofNat (wideNat% "AAABeaNOFf2imUUf/mtvAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAGRYr9Nv0Ss7Fsx+TmAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUeUq8wFPpp+IicH3v"),
  Int.ofNat (wideNat% "AAABsgsa/GNe/Pjs36f+AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAF/A2FZTNz5hQd6rGn"),
  Int.ofNat (wideNat% "dDI/aTpZajynYfmsAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB6/PWfi3sfb5tHIw/"),
  Int.ofNat (wideNat% "ewkOrEAi7IXQJCk1"),
  Int.ofNat (wideNat% "HQyP2k6WWo8p2H5r")]
noncomputable def vals1 : Array ℤ := #[
  0,
  0,
  0,
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-2088]?).getD 0

theorem f2088 : getLine false 2088 = Patch.fold 2088 (patch.overlap 2088) (data false) := by decide +kernel
theorem t2088 : getLine true 2088 = Patch.fold 2088 (patch.overlap 2088) (data true) := by decide +kernel
theorem line2088 : patch.ready bank getLine 2088 1 := Patch.one prepared f2088 t2088

theorem f2089 : getLine false 2089 = Patch.fold 2089 (patch.overlap 2089) (data false) := by decide +kernel
theorem t2089 : getLine true 2089 = Patch.fold 2089 (patch.overlap 2089) (data true) := by decide +kernel
theorem line2089 : patch.ready bank getLine 2089 1 := Patch.one prepared f2089 t2089

theorem f2090 : getLine false 2090 = Patch.fold 2090 (patch.overlap 2090) (data false) := by decide +kernel
theorem t2090 : getLine true 2090 = Patch.fold 2090 (patch.overlap 2090) (data true) := by decide +kernel
theorem line2090 : patch.ready bank getLine 2090 1 := Patch.one prepared f2090 t2090

theorem f2091 : getLine false 2091 = Patch.fold 2091 (patch.overlap 2091) (data false) := by decide +kernel
theorem t2091 : getLine true 2091 = Patch.fold 2091 (patch.overlap 2091) (data true) := by decide +kernel
theorem line2091 : patch.ready bank getLine 2091 1 := Patch.one prepared f2091 t2091

theorem f2092 : getLine false 2092 = Patch.fold 2092 (patch.overlap 2092) (data false) := by decide +kernel
theorem t2092 : getLine true 2092 = Patch.fold 2092 (patch.overlap 2092) (data true) := by decide +kernel
theorem line2092 : patch.ready bank getLine 2092 1 := Patch.one prepared f2092 t2092

theorem f2093 : getLine false 2093 = Patch.fold 2093 (patch.overlap 2093) (data false) := by decide +kernel
theorem t2093 : getLine true 2093 = Patch.fold 2093 (patch.overlap 2093) (data true) := by decide +kernel
theorem line2093 : patch.ready bank getLine 2093 1 := Patch.one prepared f2093 t2093

theorem f2094 : getLine false 2094 = Patch.fold 2094 (patch.overlap 2094) (data false) := by decide +kernel
theorem t2094 : getLine true 2094 = Patch.fold 2094 (patch.overlap 2094) (data true) := by decide +kernel
theorem line2094 : patch.ready bank getLine 2094 1 := Patch.one prepared f2094 t2094

theorem f2095 : getLine false 2095 = Patch.fold 2095 (patch.overlap 2095) (data false) := by decide +kernel
theorem t2095 : getLine true 2095 = Patch.fold 2095 (patch.overlap 2095) (data true) := by decide +kernel
theorem line2095 : patch.ready bank getLine 2095 1 := Patch.one prepared f2095 t2095
theorem done : patch.ready bank getLine 2088 8 :=
  (Patch.append (Patch.append (Patch.append line2088 line2089) (Patch.append line2090 line2091)) (Patch.append (Patch.append line2092 line2093) (Patch.append line2094 line2095)))
end
end SphericalDesigns.Construction.Gram.P051.B058
