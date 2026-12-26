import SphericalDesigns.Gram.Patches.P029.Inputs

namespace SphericalDesigns.Construction.Gram.P029.B007
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "ABT/TaSaF30nl3oGAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAceQCm57QQG+qFt/ZSAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAMRQ6nzU8TIs2AD5peYX////////////////////////////////////////////////////////////////////////////////////////////////////////////cfzX4MPikN+fgni4HccO"),
  Int.ofNat (wideNat% "AuFhyxLmsGhaEuWgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAF7rMQIoclB3NJMlOPm////////////////////////////////////////////////////////////////////////////////////////////////////////////+5A7/S1hkrgQZw4iXGoq"),
  Int.ofNat (wideNat% "AAHVSVIAT+vnCUihAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACTTcRx/ts42cGjsGWAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA8TPmjHX0WHsOrKD6Cp"),
  Int.ofNat (wideNat% "AD4EAZzSVN7u/RbhAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAURV5XicaMRboUnrsm"),
  Int.ofNat (wideNat% "AAAn2T8wrX1uyi3fAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAKP88eNhWBc2RZfN+"),
  Int.ofNat (wideNat% "AAOcFvu3hoxZXmyZ"),
  Int.ofNat (wideNat% "AAADAPaBKMzHSlwy")]
noncomputable def vals1 : Array ℤ := #[
  Int.ofNat (wideNat% "AAABTgk758R5+1jEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAn6AGDiE8c9hlNIe"),
  Int.ofNat (wideNat% "AAAzNK69HAHxEWHV"),
  Int.ofNat (wideNat% "G9YaU1Bff5y7"),
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-252]?).getD 0

theorem f252 : getLine false 252 = Patch.fold 252 (patch.overlap 252) (data false) := by decide +kernel
theorem t252 : getLine true 252 = Patch.fold 252 (patch.overlap 252) (data true) := by decide +kernel
theorem line252 : patch.ready bank getLine 252 1 := Patch.one prepared f252 t252

theorem f253 : getLine false 253 = Patch.fold 253 (patch.overlap 253) (data false) := by decide +kernel
theorem t253 : getLine true 253 = Patch.fold 253 (patch.overlap 253) (data true) := by decide +kernel
theorem line253 : patch.ready bank getLine 253 1 := Patch.one prepared f253 t253

theorem f254 : getLine false 254 = Patch.fold 254 (patch.overlap 254) (data false) := by decide +kernel
theorem t254 : getLine true 254 = Patch.fold 254 (patch.overlap 254) (data true) := by decide +kernel
theorem line254 : patch.ready bank getLine 254 1 := Patch.one prepared f254 t254

theorem f255 : getLine false 255 = Patch.fold 255 (patch.overlap 255) (data false) := by decide +kernel
theorem t255 : getLine true 255 = Patch.fold 255 (patch.overlap 255) (data true) := by decide +kernel
theorem line255 : patch.ready bank getLine 255 1 := Patch.one prepared f255 t255

theorem f256 : getLine false 256 = Patch.fold 256 (patch.overlap 256) (data false) := by decide +kernel
theorem t256 : getLine true 256 = Patch.fold 256 (patch.overlap 256) (data true) := by decide +kernel
theorem line256 : patch.ready bank getLine 256 1 := Patch.one prepared f256 t256

theorem f257 : getLine false 257 = Patch.fold 257 (patch.overlap 257) (data false) := by decide +kernel
theorem t257 : getLine true 257 = Patch.fold 257 (patch.overlap 257) (data true) := by decide +kernel
theorem line257 : patch.ready bank getLine 257 1 := Patch.one prepared f257 t257

theorem f258 : getLine false 258 = Patch.fold 258 (patch.overlap 258) (data false) := by decide +kernel
theorem t258 : getLine true 258 = Patch.fold 258 (patch.overlap 258) (data true) := by decide +kernel
theorem line258 : patch.ready bank getLine 258 1 := Patch.one prepared f258 t258
theorem done : patch.ready bank getLine 252 7 :=
  (Patch.append (Patch.append line252 (Patch.append line253 line254)) (Patch.append (Patch.append line255 line256) (Patch.append line257 line258)))
end
end SphericalDesigns.Construction.Gram.P029.B007
