import SphericalDesigns.LatitudeResidueRead
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Finset Complex
noncomputable section
variable {p:ℕ}[NeZero p]
lemma congr_period (c:ℤ→ℂ){a b:ℤ}(eq:(a:ZMod p)=(b:ZMod p)):
 sourcePeriod c p a=sourcePeriod c p b:=by
 apply tsum_congr;intro l
 have h(l a:ℤ):((p:ℤ)∣l-a) ↔ (a:ZMod p)=(l:ZMod p):=(ZMod.intCast_eq_intCast_iff_dvd_sub a l p).symm
 simp only[h,eq]
/-- Finite character readout of a translated, genuinely periodized physical
column. Shift handling is by exact modular equality, including both poles. -/
theorem translated_character(c:ℤ→ℂ)(A:ZMod p→ℂ)(ac:Summable (fun k=>‖c k‖))
 (mult:∀x y,A (x+y)=A x*A y)(shift:ℤ)(v:ℂ)
 (val:HasSum (fun k:ℤ=>c k*A (k:ZMod p)) v):
 (∑j:ZMod p,A j*sourcePeriod c p ((j.val:ℤ)-shift))=A (shift:ZMod p)*v:=by
 have e:=read_period c A ac;have d:=e.unique (val.congr_fun (fun k=>mul_comm _ _));rw[←d,Finset.mul_sum]
 rw[←Equiv.sum_comp (Equiv.addRight (shift:ZMod p)) (fun j:ZMod p=>A j*sourcePeriod c p ((j.val:ℤ)-shift))]
 apply sum_congr rfl;intro j _
 simp only[Equiv.coe_addRight,mult]
 rw[congr_period c (a:=(((j+(shift:ZMod p)).val:ℤ)-shift)) (b:=(j.val:ℤ)) (by
   push_cast;rw[ZMod.natCast_zmod_val,ZMod.natCast_zmod_val,add_sub_cancel_right])]
 ring
#print axioms translated_character
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
