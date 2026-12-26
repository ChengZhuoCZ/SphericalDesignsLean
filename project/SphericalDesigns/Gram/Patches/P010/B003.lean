import SphericalDesigns.Gram.Patches.P010.Inputs

namespace SphericalDesigns.Construction.Gram.P010.B003
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "AInaU6dYXoBCmANIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA9AiHdSn/NlP2gz/JAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB6BGJyudd8kIIYgQH1AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACCaHdeL8kBt5mqrexxa"),
  -Int.ofNat (wideNat% "A09rFfohHituKhBCAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB6UXHAKwjaWLXMEhfAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACZUPJek9fmDaqNf6hS"),
  -Int.ofNat (wideNat% "AAMyRIN0ieP1Ajf0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABWBvpGQAciSCDu/kAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACZ5SwdyjAEIZJynZ6"),
  -Int.ofNat (wideNat% "ABJ2CEQQgoPN0lujAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACTpZEzGJVfEBOrIq"),
  -Int.ofNat (wideNat% "AAASJa88KfhctXpsAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABtcKZ/u7gK0TVJW"),
  -Int.ofNat (wideNat% "AABcYqx9ii1edGiI"),
  -Int.ofNat (wideNat% "Qs1gU0ykMGgP")]
noncomputable def vals1 : Array ℤ := #[
  -Int.ofNat (wideNat% "AAAwAI55vsKCl8NgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQETMTp3GQffqT0FAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAewGaKGkx1UM8O1Nz"),
  -Int.ofNat (wideNat% "AAFgo5/0Xx52kv+WAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAZexkL+VMVRj4qZd"),
  -Int.ofNat (wideNat% "AAABGjkhC7JV2WMkAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUehBdFPdXX+ZRd"),
  -Int.ofNat (wideNat% "AAAF4qa1AXLuvDOg"),
  -Int.ofNat (wideNat% "BE8KRoebsT4Y"),
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-108]?).getD 0

theorem f108 : getLine false 108 = Patch.fold 108 (patch.overlap 108) (data false) := by decide +kernel
theorem t108 : getLine true 108 = Patch.fold 108 (patch.overlap 108) (data true) := by decide +kernel
theorem line108 : patch.ready bank getLine 108 1 := Patch.one prepared f108 t108

theorem f109 : getLine false 109 = Patch.fold 109 (patch.overlap 109) (data false) := by decide +kernel
theorem t109 : getLine true 109 = Patch.fold 109 (patch.overlap 109) (data true) := by decide +kernel
theorem line109 : patch.ready bank getLine 109 1 := Patch.one prepared f109 t109

theorem f110 : getLine false 110 = Patch.fold 110 (patch.overlap 110) (data false) := by decide +kernel
theorem t110 : getLine true 110 = Patch.fold 110 (patch.overlap 110) (data true) := by decide +kernel
theorem line110 : patch.ready bank getLine 110 1 := Patch.one prepared f110 t110

theorem f111 : getLine false 111 = Patch.fold 111 (patch.overlap 111) (data false) := by decide +kernel
theorem t111 : getLine true 111 = Patch.fold 111 (patch.overlap 111) (data true) := by decide +kernel
theorem line111 : patch.ready bank getLine 111 1 := Patch.one prepared f111 t111

theorem f112 : getLine false 112 = Patch.fold 112 (patch.overlap 112) (data false) := by decide +kernel
theorem t112 : getLine true 112 = Patch.fold 112 (patch.overlap 112) (data true) := by decide +kernel
theorem line112 : patch.ready bank getLine 112 1 := Patch.one prepared f112 t112

theorem f113 : getLine false 113 = Patch.fold 113 (patch.overlap 113) (data false) := by decide +kernel
theorem t113 : getLine true 113 = Patch.fold 113 (patch.overlap 113) (data true) := by decide +kernel
theorem line113 : patch.ready bank getLine 113 1 := Patch.one prepared f113 t113

theorem f114 : getLine false 114 = Patch.fold 114 (patch.overlap 114) (data false) := by decide +kernel
theorem t114 : getLine true 114 = Patch.fold 114 (patch.overlap 114) (data true) := by decide +kernel
theorem line114 : patch.ready bank getLine 114 1 := Patch.one prepared f114 t114
theorem done : patch.ready bank getLine 108 7 :=
  (Patch.append (Patch.append line108 (Patch.append line109 line110)) (Patch.append (Patch.append line111 line112) (Patch.append line113 line114)))
end
end SphericalDesigns.Construction.Gram.P010.B003
