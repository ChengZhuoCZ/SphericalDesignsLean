import SphericalDesigns.LatitudeMassPackedJets
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 32768
local instance : Inhabited ZBox := ⟨⟨0,0⟩⟩
local instance : Inhabited Box := ⟨zeroBox⟩
lemma sumBox_congr {f g:ℕ→Box}{n:ℕ}(h:∀j<n,f j=g j):sumBox f n=sumBox g n:=by
 induction n with
 |zero=>rfl
 |succ n ih=>simp only[sumBox,ih (fun j lor=>h j (by omega)),h n (by omega)]
def fastCauchy(z:RowArrays)(j:ℕ):Box:=sumBox (fun p=>Numeric.scale Q300 z.a[j-p]! z.t[p]!) (j+1)
def fastAverage(k:ℤ)(u:ℚ):Box:=
 let z:=(rows k u 64).1
 sumBox (fun j=>Numeric.scale Q300 (divPos (SphereCert.Support.powB Q300 (intMulB piWide 2) j) ((j:ℤ)+1)) (fastCauchy z j)) 64
theorem fastCauchy_eq(k:ℤ)(u:ℚ)(j:ℕ)(hj:j<64):
 fastCauchy (rows k u 64).1 j=cauchy k u j:=by
 unfold fastCauchy cauchy
 refine sumBox_congr (n:=j+1) ?_
 intro p hp
 have ea:=(stored k u (show j-p<64 by omega)).1
 have et:=(stored k u (show p<64 by omega)).2
 exact congrArg₂ (Numeric.scale Q300) ea et
theorem fastAverage_eq(k:ℤ)(u:ℚ):fastAverage k u=averageBox k u:=by
 unfold fastAverage averageBox
 exact sumBox_congr (n:=64) (fun j h=>congrArg (Numeric.scale Q300 _) (fastCauchy_eq k u j h))
theorem fastAverage_ok(k:ℤ)(u:ℚ)(hk:|k|≤125)(hu:|u|≤2)(sep:strict (argBox k u)):Holds Q300 (fastAverage k u) (averaged k u):=by
 rw[fastAverage_eq];exact averageBox_ok k u hk hu sep
#print axioms fastAverage_ok
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
