import SphericalDesigns.WindTail.Chebyshev
namespace SphericalDesigns.Mask.Tail
open Real
noncomputable section
/-- Positive branch of the ellipse parametrization, continuous at |5x/8|=1. -/
def growth (x:ℝ):ℝ:=let u:=|5*x/8|; if u≤1 then 1 else u+sqrt (u^2-1)
lemma growth_props(x:ℝ):1≤growth x ∧ |5*x/8|≤growth x ∧ (∀i,|tv i (5*x/8)|≤growth x^i) ∧
 (1≤|5*x/8| → growth x+(growth x)⁻¹=2*|5*x/8|):=by
 let u:=|5*x/8|
 change 1≤(if u≤1 then (1:ℝ) else u+sqrt (u^2-1)) ∧ _
 by_cases hu:u≤1
 · have e:growth x=1:=if_pos hu
   rw[if_pos hu,e]
   refine ⟨le_rfl,hu,fun i=>?_,fun h=>?_⟩
   · simpa only[one_pow] using tv_inside i hu
   · have hh:u=1:=le_antisymm hu h
     change 1+(1:ℝ)⁻¹=2*u
     rw[hh];norm_num
 · have hh:1<u:=lt_of_not_ge hu
   have rr:0≤u^2-1:=by nlinarith only[hh,sq_nonneg (u-1)]
   have se:=sq_sqrt rr
   have sp:=sqrt_nonneg (u^2-1)
   have one:1≤u+sqrt (u^2-1):=by linarith
   have inv:(u+sqrt (u^2-1))⁻¹=u-sqrt (u^2-1):=by
    have nz:u+sqrt (u^2-1)≠0:=by linarith
    rw[←one_div,div_eq_iff nz]
    nlinarith only[se]
   have link:(u+sqrt (u^2-1))+(u+sqrt (u^2-1))⁻¹=2*u:=by rw[inv];ring
   have e:growth x=u+sqrt (u^2-1):=if_neg hu
   rw[if_neg hu,e]
   exact ⟨one,by linarith,fun i=>tv_outside i one link,fun _=>link⟩
end
end SphericalDesigns.Mask.Tail
