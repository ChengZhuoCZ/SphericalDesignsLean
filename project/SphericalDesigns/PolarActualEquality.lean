import SphericalDesigns.PolarRemovable
namespace SphericalDesigns.Construction.PolarSinc
open Complex
open Latitude.Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 2200000
theorem invScale(H v:ℂ)(h:H≠0)(q:v≠0):
  (sincC (H*v))⁻¹/(4*H*v)=1/(4*Complex.sin (H*v)):=by
 rw[sincC,if_neg (mul_ne_zero h q),inv_div]
 by_cases sn:Complex.sin (H*v)=0
 · simp[sn]
 · field_simp
lemma sincC_neg(z:ℂ):sincC (-z)=sincC z:=by by_cases h:z=0 <;>simp[sincC,h]
theorem actual_decomp (L H e u:ℝ)(h:H≠0)(e0:e≠0)(dc:Real.cos (e/2)≠0)
 (hp:u+e≠0)(hm:u-e≠0):
 dExt H e (xStar L H e) u=(rawD L H e u:ℂ):=by
 let z:ℂ:=u;let t:ℂ:=e;let h':ℂ:=H;let d:=Complex.cos (t/2);let c:=Complex.cos (z/2)
 let X:ℂ:=xStar L H e;let p:=(sincC (h'*(z+t)))⁻¹;let q:=(sincC (h'*(z-t)))⁻¹
 have hn:h'≠0:=Complex.ofReal_ne_zero.mpr h
 have en:t≠0:=Complex.ofReal_ne_zero.mpr e0
 have dn:d≠0:=by dsimp[d,t];rw[←Complex.ofReal_ofNat 2,←Complex.ofReal_div,←Complex.ofReal_cos];exact Complex.ofReal_ne_zero.mpr dc
 have ep:z+t≠0:=by dsimp[z,t];rw[←Complex.ofReal_add];exact Complex.ofReal_ne_zero.mpr hp
 have em:z-t≠0:=by dsimp[z,t];rw[←Complex.ofReal_sub];exact Complex.ofReal_ne_zero.mpr hm
 have cpr:(cPrime L H e:ℂ)=2*h'/(t*d)-t*X:=by
   dsimp[h',t,d,X];push_cast [xStar]
   dsimp[d,t] at dn;dsimp[t] at en;field_simp[dn,en] <;> ring
 have α: h'*phiC (h'*(z+t))=(p-1)/(z+t):=by dsimp[phiC,p];field_simp
 have β: h'*phiC (h'*(z-t))=(q-1)/(z-t):=by dsimp[phiC,q];field_simp
 have e₁:p/(4*h'*(t+z))=1/(4*Complex.sin (h'*(t+z))):=by rw[add_comm t z];exact invScale h' _ hn ep
 have e₂:q/(4*h'*(t-z))=1/(4*Complex.sin (h'*(t-z))):=by
   rw[show t-z= -(z-t) by ring];simpa only[mul_neg,sincC_neg] using invScale h' (-(z-t)) hn (neg_ne_zero.mpr em)
 have eq:=decomposition h' t X c d z p q hn en dn ep em
 dsimp only at eq
 have right:dExt h' t X z=(c-d)/(2*d*(t^2-z^2))+c*(((p-1)/(z+t)-(q-1)/(z-t))/(4*t*d)-X*(p+q)/(8*h')):=by
   unfold dExt bExt;rw[aExt_eq t z ep em dn,mul_sub h' (phiC _) (phiC _),α,β]
 rw[right,←eq,←cpr]
 rw[show ((cPrime L H e:ℂ)-z*X)*p/(4*h'*(t+z))=((cPrime L H e:ℂ)-z*X)*(p/(4*h'*(t+z))) by ring,
    show ((cPrime L H e:ℂ)+z*X)*q/(4*h'*(t-z))=((cPrime L H e:ℂ)+z*X)*(q/(4*h'*(t-z))) by ring,e₁,e₂]
 dsimp[c,z,t,h',X];unfold rawD sfun;push_cast;rfl
#print axioms actual_decomp
end
end SphericalDesigns.Construction.PolarSinc
