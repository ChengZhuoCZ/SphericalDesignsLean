import SphericalDesigns.Gram.Patches.P019.Inputs

namespace SphericalDesigns.Construction.Gram.P019.B004
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "CPopZIc7bi8hyv7AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAesMvygpOV5XO5MhjUAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAE1Hra58WI7XJoC/CXNS////////////////////////////////////////////////////////////////////////////////////////////////////////////30r/g8VdwVR+lAlw0Yi+///////////////////////////////////////////////////////////////////////////////////////////////////////////6eOxJV+KpS6S5/x/q4Jvq"),
  Int.ofNat (wideNat% "AAN/vSBcnxPBxfPzAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAANInYKdjT7om9dkl3AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADPRCboLwfaCVMhtUuVAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAJu05xXaLuz7uSXl9RrW////////////////////////////////////////////////////////////////////////////////////////////////////////////3KBeWM9BLiloTxLyG9ZM"),
  Int.ofNat (wideNat% "AGGVt6c6qe3L/Np2AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABPWfc+kJ98kzy+Ni+AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAALoXzxs0oivUc9zgOp6/////////////////////////////////////////////////////////////////////////////////////////////////////////////vYtSURCaEV8t8b5r0Ib"),
  Int.ofNat (wideNat% "AAAmgWRir7TRSe0YAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAiZ5pKWuZu7712ywAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAH8PVFEwdEfcvrPDzTAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUvkMnsAdhipCNFXwZD"),
  Int.ofNat (wideNat% "AAQBL+FIM4E9P3sEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADF8OiEG+q/STGVTcAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYf4aZUVW3YS0qchGW"),
  Int.ofNat (wideNat% "AAABmVKoW3boXOrUAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABXFVW9+Z/YEvOEYAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPdRaVcoMk8HOAhG1"),
  Int.ofNat (wideNat% "AAAn60ex7RVsuAZQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAFCPqZg1xBq0q/pT"),
  Int.ofNat (wideNat% "EFqueIykK3TtAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC3jUHC8f0ND6NL"),
  Int.ofNat (wideNat% "AAABSCyZX/lVEHOU"),
  Int.ofNat (wideNat% "AHeelbrgHn+v")]
noncomputable def vals1 : Array ℤ := #[
  Int.ofNat (wideNat% "AAAeKWFDAYDfyjHtAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAdqzi+ey7nGFn4oXAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAHUe107N+yTdvpvg5nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAViqRcYhVbvVdwyYYkI"),
  Int.ofNat (wideNat% "AANeHGOxLvh0QhBiAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACyWI5vvll+aJepKYAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAXVI6wv71/w7sZUAcA"),
  Int.ofNat (wideNat% "AAABTAbckiRwxkf0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABM1gXoEXCbKtVRLAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAOGvo6Q91EFooqD0w"),
  Int.ofNat (wideNat% "AAAiw23xpScYWIqlAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEn7Ij/9mlGl3Ur1"),
  Int.ofNat (wideNat% "DZ1nLqClzz3fAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACvbyIVg217e6UP"),
  Int.ofNat (wideNat% "AAABN+xUb+1WLTTV"),
  Int.ofNat (wideNat% "AHBuruxocgpB"),
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-144]?).getD 0

theorem f144 : getLine false 144 = Patch.fold 144 (patch.overlap 144) (data false) := by decide +kernel
theorem t144 : getLine true 144 = Patch.fold 144 (patch.overlap 144) (data true) := by decide +kernel
theorem line144 : patch.ready bank getLine 144 1 := Patch.one prepared f144 t144

theorem f145 : getLine false 145 = Patch.fold 145 (patch.overlap 145) (data false) := by decide +kernel
theorem t145 : getLine true 145 = Patch.fold 145 (patch.overlap 145) (data true) := by decide +kernel
theorem line145 : patch.ready bank getLine 145 1 := Patch.one prepared f145 t145

theorem f146 : getLine false 146 = Patch.fold 146 (patch.overlap 146) (data false) := by decide +kernel
theorem t146 : getLine true 146 = Patch.fold 146 (patch.overlap 146) (data true) := by decide +kernel
theorem line146 : patch.ready bank getLine 146 1 := Patch.one prepared f146 t146

theorem f147 : getLine false 147 = Patch.fold 147 (patch.overlap 147) (data false) := by decide +kernel
theorem t147 : getLine true 147 = Patch.fold 147 (patch.overlap 147) (data true) := by decide +kernel
theorem line147 : patch.ready bank getLine 147 1 := Patch.one prepared f147 t147

theorem f148 : getLine false 148 = Patch.fold 148 (patch.overlap 148) (data false) := by decide +kernel
theorem t148 : getLine true 148 = Patch.fold 148 (patch.overlap 148) (data true) := by decide +kernel
theorem line148 : patch.ready bank getLine 148 1 := Patch.one prepared f148 t148

theorem f149 : getLine false 149 = Patch.fold 149 (patch.overlap 149) (data false) := by decide +kernel
theorem t149 : getLine true 149 = Patch.fold 149 (patch.overlap 149) (data true) := by decide +kernel
theorem line149 : patch.ready bank getLine 149 1 := Patch.one prepared f149 t149

theorem f150 : getLine false 150 = Patch.fold 150 (patch.overlap 150) (data false) := by decide +kernel
theorem t150 : getLine true 150 = Patch.fold 150 (patch.overlap 150) (data true) := by decide +kernel
theorem line150 : patch.ready bank getLine 150 1 := Patch.one prepared f150 t150

theorem f151 : getLine false 151 = Patch.fold 151 (patch.overlap 151) (data false) := by decide +kernel
theorem t151 : getLine true 151 = Patch.fold 151 (patch.overlap 151) (data true) := by decide +kernel
theorem line151 : patch.ready bank getLine 151 1 := Patch.one prepared f151 t151

theorem f152 : getLine false 152 = Patch.fold 152 (patch.overlap 152) (data false) := by decide +kernel
theorem t152 : getLine true 152 = Patch.fold 152 (patch.overlap 152) (data true) := by decide +kernel
theorem line152 : patch.ready bank getLine 152 1 := Patch.one prepared f152 t152

theorem f153 : getLine false 153 = Patch.fold 153 (patch.overlap 153) (data false) := by decide +kernel
theorem t153 : getLine true 153 = Patch.fold 153 (patch.overlap 153) (data true) := by decide +kernel
theorem line153 : patch.ready bank getLine 153 1 := Patch.one prepared f153 t153
theorem done : patch.ready bank getLine 144 10 :=
  (Patch.append (Patch.append (Patch.append line144 line145) (Patch.append line146 (Patch.append line147 line148))) (Patch.append (Patch.append line149 line150) (Patch.append line151 (Patch.append line152 line153))))
end
end SphericalDesigns.Construction.Gram.P019.B004
