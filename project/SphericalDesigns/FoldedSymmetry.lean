import SphericalDesigns.RealFiniteRing
namespace SphericalDesigns.Construction
open Finset Complex
open scoped ComplexConjugate
noncomputable section
theorem negative_bin {N:ℕ}{I:Type*}[Fintype I](o:I→ZMod N)(a:I→ℂ)(r:ZMod N):
 phaseFold o a (-r)=conj (phaseFold o a r):=by
 unfold phaseFold;rw[map_sum]
 apply sum_congr rfl;intro i _
 rw[map_div₀,map_add];simp only[map_ofNat]
 have h₁: (-o i=r) ↔ (o i= -r):=neg_eq_iff_eq_neg
 have h₂: (-o i= -r) ↔ (o i=r):=neg_inj
 have gate(P:Prop)[Decidable P](a:ℂ):conj (if P then a else 0)=if P then conj a else 0:=by by_cases v:P <;>simp[v]
 simp only[h₁,h₂,gate,starRingEnd_self_apply,add_comm]
theorem folded_negative_norm {N:ℕ}[NeZero N]{I:Type*}[Fintype I](o:I→ℕ)(a:I→ℂ)(s:ℝ)(r:ZMod N):
 ‖foldedAmplitudes o a s (-r)‖=‖foldedAmplitudes o a s r‖:=by
 unfold foldedAmplitudes;rw[negative_bin];simp
def representativeMag {N:ℕ}[NeZero N](r:ZMod N):ℕ:=min r.val ((-r).val)
theorem representative_cases {N:ℕ}[NeZero N](r:ZMod N):
 (representativeMag r:ZMod N)=r ∨ (representativeMag r:ZMod N)= -r:=by
 unfold representativeMag
 rcases le_total r.val (-r).val with h|h
 · left;rw[min_eq_left h];simp
 · right;rw[min_eq_right h];simp
theorem representative_half {N:ℕ}[NeZero N](r:ZMod N):2*representativeMag r≤N:=by
 by_cases e:r=0
 · simp[e,representativeMag]
 · letI:NeZero r:=⟨e⟩
   have v:=ZMod.val_neg_of_ne_zero r
   unfold representativeMag;rw[v];have :=ZMod.val_lt r;omega
theorem representative_norm {N:ℕ}[NeZero N]{I:Type*}[Fintype I](o:I→ℕ)(a:I→ℂ)(s:ℝ)(r:ZMod N):
 ‖foldedAmplitudes o a s (representativeMag r:ZMod N)‖=‖foldedAmplitudes o a s r‖:=by
 rcases representative_cases r with h|h
 · rw[h]
 · rw[h,folded_negative_norm]
#print axioms representative_half
#print axioms representative_norm
end
end SphericalDesigns.Construction
