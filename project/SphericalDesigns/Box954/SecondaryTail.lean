import SphericalDesigns.Box954.ProperMultiples
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
private lemma linear26(k:ℕ):((26+k:ℕ):ℝ)≤26*(27/26:ℝ)^k:=by
 induction k with
 |zero=>norm_num
 |succ k ih=>
  have p:1≤(27/26:ℝ)^k:=one_le_pow₀ (by norm_num)
  simp only[pow_succ,Nat.cast_add,Nat.cast_ofNat,Nat.cast_succ] at *
  linarith only[ih,p]
theorem secondary_all(q:chartCell):
 (∑m∈Ico 1 954,∑l∈Ico m 954,‖properPart q m l‖^2)<(13/1000000:ℝ)^2:=by
 let a:ℝ:=43/200
 let c:ℝ:=4*504^2*26*a^26
 let r:ℝ:=(27/26)*a
 have cp:0≤c:=by norm_num[c,a]
 have split:((∑m∈Ico 1 26,∑l∈Ico m 954,‖properPart q m l‖^2):ℝ)=0:=by
  apply sum_eq_zero;intro m hm;simp only[low_vanish q (mem_Ico.mp hm).2,norm_zero,zero_pow (by decide:2≠0),sum_const_zero]
 rw[←sum_Ico_consecutive (f:=fun m=>∑l∈Ico m 954,‖properPart q m l‖^2) (by decide:1≤26) (by decide:26≤954),split,zero_add,sum_Ico_eq_sum_range]
 have single(k:ℕ):(∑l∈Ico (26+k) 954,‖properPart q (26+k) l‖^2)≤c*r^k:=by
  have bd:=proper_single q (25+k)
  rw[show 25+k+1=26+k by omega] at bd
  have e:((25+k:ℕ):ℝ)+1=((26+k:ℕ):ℝ):=by push_cast;ring
  rw[e] at bd
  apply bd.trans
  have step:=mul_le_mul_of_nonneg_right (linear26 k) (pow_nonneg (by norm_num:0≤(43/200:ℝ)) (26+k))
  dsimp[c,r,a];rw[mul_pow]
  rw[pow_add] at step ⊢
  nlinarith only[step]
 calc
  _ ≤ ∑k∈range (954-26),c*r^k := sum_le_sum fun k _ => single k
  _ ≤ c*(1/(1-r)) := by
    rw[←mul_sum]
    apply mul_le_mul_of_nonneg_left _ cp
    simpa only[Nat.Ico_zero_eq_range,pow_zero] using
     (geom_sum_Ico_le_of_lt_one (m:=0) (n:=954-26) (by norm_num[r,a]:0≤r) (by norm_num[r,a]:r<1))
  _ < _:=by norm_num[c,r,a]
#print axioms secondary_all
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
