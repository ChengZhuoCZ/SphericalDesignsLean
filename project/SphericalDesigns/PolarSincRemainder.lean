import SphericalDesigns.PolarSincPhysical
namespace SphericalDesigns.Construction.PolarSinc
open Real Finset
noncomputable section
set_option maxHeartbeats 1000000
def cutTerm(n:ℕ):ℝ:=8*(2*n:ℝ)^3*(57/100:ℝ)^(2*n)
lemma cutRatio{n:ℕ}(h:49≤n):cutTerm (n+1)≤cutTerm n/2:=by
 have hh:49≤(n:ℝ):=by exact_mod_cast h
 have le:2*((n:ℝ)+1)≤(50/49)*(2*(n:ℝ)):=by linarith
 have cu:=pow_le_pow_left₀ (by positivity:0≤2*((n:ℝ)+1)) le 3
 rw[mul_pow] at cu
 have v:0≤(2*(n:ℝ))^3:=by positivity
 have cu':8*(2*((n:ℝ)+1))^3*(57/100)^2≤(8*(2*(n:ℝ))^3)/2:=by linarith only[cu,v]
 unfold cutTerm;push_cast
 rw[show 2*(n+1)=2*n+2 by omega,pow_add]
 convert mul_le_mul_of_nonneg_right cu' (show 0≤(57/100:ℝ)^(2*n) by positivity) using 1 <;> ring
lemma geometric_major(n:ℕ):cutTerm (49+n)≤cutTerm 49*(1/2)^n:=by
 induction n with
 |zero=>simp
 |succ n ih=>have e:=cutRatio (n:=49+n) (by omega);rw[pow_succ];change cutTerm ((49+n)+1)≤_;linarith only[e,ih]
theorem cut_tail: ∑'n:ℕ,cutTerm (49+n)<1/10^15:=by
 have sm:=summable_geometric_of_lt_one (by norm_num:0≤(1/2:ℝ)) (by norm_num)
 have s1:=Summable.of_nonneg_of_le (fun n=>show 0≤cutTerm (49+n) by unfold cutTerm;positivity) geometric_major (sm.mul_left (cutTerm 49))
 have z:=s1.tsum_le_tsum geometric_major (sm.mul_left (cutTerm 49));rw[tsum_mul_left,tsum_geometric_of_lt_one (by norm_num) (by norm_num)] at z
 exact z.trans_lt (by norm_num[cutTerm])
theorem scaled_tail{H u e:ℝ}(hh:0≤H)(hm:H≤149/100)(hu:|u|≤114/100)(he:0≤e)(eh:e≤1/950):
  H*(|u|+e)/3 ≤ 57/100:=by
 have z:=mul_le_mul_of_nonneg_left (add_le_add hu eh) hh
 have s:=mul_le_mul_of_nonneg_right hm (show 0≤114/100+(1/950:ℝ) by norm_num)
 linarith only[z,s]
#print axioms cut_tail
end
end SphericalDesigns.Construction.PolarSinc
