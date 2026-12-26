import SphericalDesigns.Box954.Dual.Bunch00
import SphericalDesigns.Box954.Dual.Bunch01
import SphericalDesigns.Box954.Dual.Bunch02
import SphericalDesigns.Box954.Dual.Bunch03
import SphericalDesigns.Box954.Dual.Bunch04
import SphericalDesigns.Box954.Dual.Bunch05
import SphericalDesigns.Box954.Dual.Bunch06
import SphericalDesigns.Box954.Dual.Bunch07
import SphericalDesigns.Box954.Dual.Bunch08
import SphericalDesigns.Box954.Dual.Bunch09
import SphericalDesigns.Box954.Dual.Bunch10
import SphericalDesigns.Box954.Dual.Bunch11
import SphericalDesigns.Box954.Dual.Bunch12
import SphericalDesigns.Box954.Dual.Bunch13
import SphericalDesigns.Box954.Dual.Bunch14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def data(r:Nat):RawRow:=
 if r<8 then bunch0[r-0]! else
 if r<16 then bunch1[r-8]! else
 if r<24 then bunch2[r-16]! else
 if r<32 then bunch3[r-24]! else
 if r<40 then bunch4[r-32]! else
 if r<48 then bunch5[r-40]! else
 if r<56 then bunch6[r-48]! else
 if r<64 then bunch7[r-56]! else
 if r<72 then bunch8[r-64]! else
 if r<80 then bunch9[r-72]! else
 if r<88 then bunch10[r-80]! else
 if r<96 then bunch11[r-88]! else
 if r<104 then bunch12[r-96]! else
 if r<112 then bunch13[r-104]! else
 bunch14[r-112]!
theorem data_ok(r:Fin 116):Numeric r.val (data r.val):=by
 unfold data
 by_cases h0:r.val<8
 · rw[if_pos h0]
   have t:=bunch0_ok (⟨r.val-0,by omega⟩:Fin 8)
   change Numeric (0+(r.val-0)) bunch0[r.val-0]! at t
   rw[show 0+(r.val-0)=r.val by omega] at t
   exact t
 rw[if_neg h0]
 by_cases h1:r.val<16
 · rw[if_pos h1]
   have t:=bunch1_ok (⟨r.val-8,by omega⟩:Fin 8)
   change Numeric (8+(r.val-8)) bunch1[r.val-8]! at t
   rw[show 8+(r.val-8)=r.val by omega] at t
   exact t
 rw[if_neg h1]
 by_cases h2:r.val<24
 · rw[if_pos h2]
   have t:=bunch2_ok (⟨r.val-16,by omega⟩:Fin 8)
   change Numeric (16+(r.val-16)) bunch2[r.val-16]! at t
   rw[show 16+(r.val-16)=r.val by omega] at t
   exact t
 rw[if_neg h2]
 by_cases h3:r.val<32
 · rw[if_pos h3]
   have t:=bunch3_ok (⟨r.val-24,by omega⟩:Fin 8)
   change Numeric (24+(r.val-24)) bunch3[r.val-24]! at t
   rw[show 24+(r.val-24)=r.val by omega] at t
   exact t
 rw[if_neg h3]
 by_cases h4:r.val<40
 · rw[if_pos h4]
   have t:=bunch4_ok (⟨r.val-32,by omega⟩:Fin 8)
   change Numeric (32+(r.val-32)) bunch4[r.val-32]! at t
   rw[show 32+(r.val-32)=r.val by omega] at t
   exact t
 rw[if_neg h4]
 by_cases h5:r.val<48
 · rw[if_pos h5]
   have t:=bunch5_ok (⟨r.val-40,by omega⟩:Fin 8)
   change Numeric (40+(r.val-40)) bunch5[r.val-40]! at t
   rw[show 40+(r.val-40)=r.val by omega] at t
   exact t
 rw[if_neg h5]
 by_cases h6:r.val<56
 · rw[if_pos h6]
   have t:=bunch6_ok (⟨r.val-48,by omega⟩:Fin 8)
   change Numeric (48+(r.val-48)) bunch6[r.val-48]! at t
   rw[show 48+(r.val-48)=r.val by omega] at t
   exact t
 rw[if_neg h6]
 by_cases h7:r.val<64
 · rw[if_pos h7]
   have t:=bunch7_ok (⟨r.val-56,by omega⟩:Fin 8)
   change Numeric (56+(r.val-56)) bunch7[r.val-56]! at t
   rw[show 56+(r.val-56)=r.val by omega] at t
   exact t
 rw[if_neg h7]
 by_cases h8:r.val<72
 · rw[if_pos h8]
   have t:=bunch8_ok (⟨r.val-64,by omega⟩:Fin 8)
   change Numeric (64+(r.val-64)) bunch8[r.val-64]! at t
   rw[show 64+(r.val-64)=r.val by omega] at t
   exact t
 rw[if_neg h8]
 by_cases h9:r.val<80
 · rw[if_pos h9]
   have t:=bunch9_ok (⟨r.val-72,by omega⟩:Fin 8)
   change Numeric (72+(r.val-72)) bunch9[r.val-72]! at t
   rw[show 72+(r.val-72)=r.val by omega] at t
   exact t
 rw[if_neg h9]
 by_cases h10:r.val<88
 · rw[if_pos h10]
   have t:=bunch10_ok (⟨r.val-80,by omega⟩:Fin 8)
   change Numeric (80+(r.val-80)) bunch10[r.val-80]! at t
   rw[show 80+(r.val-80)=r.val by omega] at t
   exact t
 rw[if_neg h10]
 by_cases h11:r.val<96
 · rw[if_pos h11]
   have t:=bunch11_ok (⟨r.val-88,by omega⟩:Fin 8)
   change Numeric (88+(r.val-88)) bunch11[r.val-88]! at t
   rw[show 88+(r.val-88)=r.val by omega] at t
   exact t
 rw[if_neg h11]
 by_cases h12:r.val<104
 · rw[if_pos h12]
   have t:=bunch12_ok (⟨r.val-96,by omega⟩:Fin 8)
   change Numeric (96+(r.val-96)) bunch12[r.val-96]! at t
   rw[show 96+(r.val-96)=r.val by omega] at t
   exact t
 rw[if_neg h12]
 by_cases h13:r.val<112
 · rw[if_pos h13]
   have t:=bunch13_ok (⟨r.val-104,by omega⟩:Fin 8)
   change Numeric (104+(r.val-104)) bunch13[r.val-104]! at t
   rw[show 104+(r.val-104)=r.val by omega] at t
   exact t
 rw[if_neg h13]
 have t:=bunch14_ok (⟨r.val-112,by omega⟩:Fin 4)
 change Numeric (112+(r.val-112)) bunch14[r.val-112]! at t
 rw[show 112+(r.val-112)=r.val by omega] at t
 exact t
#print axioms data_ok
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
