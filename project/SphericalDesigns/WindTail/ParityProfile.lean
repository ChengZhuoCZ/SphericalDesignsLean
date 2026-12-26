import SphericalDesigns.WindMasks.Targets
import SphericalDesigns.WindMasks.Meridian
import SphericalDesigns.MeridionalRepresentation
namespace SphericalDesigns.Mask.Tail
open Real Finset Coefficients SphericalDesigns.Construction.MeridianFourier
noncomputable section
set_option maxHeartbeats 700000
lemma sign_sine (n:ℕ):(if sineParity n then (-1:ℝ) else 1)=(-1:ℝ)^n:=by
 induction n with
 |zero=>rfl
 |succ n ih=>rw[pow_succ,←ih];cases s:sineParity n <;>simp [sineParity,s]
lemma trig_reflect {f:ℝ→ℝ}{n:ℕ}{b:Bool}(hf:f∈trigSpan b n)(x:ℝ):
 f (-x)=(if b then (-1:ℝ) else 1)*f x:=by
 obtain ⟨v,rfl⟩:=(Submodule.mem_span_range_iff_exists_fun ℝ).1 hf
 cases b <;> simp [sum_apply,Pi.smul_apply,phi,wave,mul_neg]
lemma remove_wrong_parity {f:ℝ→ℝ}{n:ℕ}{b:Bool}(hf:f∈mixed n)
 (ho:∀x,f (-x)=(if b then (-1:ℝ) else 1)*f x): f∈trigSpan b n:=by
 obtain ⟨g,hg,h,hh,e⟩:=Submodule.mem_sup.mp hf
 subst f
 have ge:=trig_reflect hg
 have he:=trig_reflect hh
 cases b
 · have H:h=0:=by
     ext x;have z:=ho x;simp only[Pi.add_apply,ge,he,ite_true,Bool.false_eq_true,ite_false,one_mul,neg_one_mul] at z
     change h x=0;linarith
   simpa only[H,add_zero] using hg
 · have G:g=0:=by
     ext x;have z:=ho x;simp only[Pi.add_apply,ge,he,ite_true,Bool.false_eq_true,ite_false,one_mul,neg_one_mul] at z
     change g x=0;linarith
   simpa only[G,zero_add] using hh
lemma mask_even (x:ℝ):eval (-x) mbase=eval x mbase:=by
 have t:twist mbase=mbase:=by decide +kernel
 rw[←eval_twist,t]
theorem mask_pure(c:ℝ)(n k:ℕ)(q:Polynomial ℝ)(deg:q.natDegree≤k)(len:mbase.length<n):
 rawMasked c n mbase q ∈ trigSpan (sineParity n) (n+k):=by
 apply remove_wrong_parity (reciprocal_in_band c mbase n k q deg len)
 intro x
 simp only[rawMasked,sin_neg,cos_neg,div_neg,mask_even,sign_sine,
   show (-sin x)^n=(-1:ℝ)^n*(sin x)^n by rw[←mul_pow,neg_one_mul]]
 ring
#print axioms mask_pure
end
end SphericalDesigns.Mask.Tail
