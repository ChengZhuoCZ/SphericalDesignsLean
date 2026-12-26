import SphericalDesigns.PolarSincBounds
namespace SphericalDesigns.Construction.PolarSinc
open PowerSeries Finset
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 32768
def A : ℚ⟦X⟧ := PowerSeries.mk a
def P : ℚ⟦X⟧ := PowerSeries.mk c
def B : ℚ⟦X⟧ := A.invOfUnit 1
def E : ℚ⟦X⟧ := 1-P*A
lemma inverse_identity:A*B=1:=by apply PowerSeries.mul_invOfUnit;rw[A,PowerSeries.constantCoeff_mk];norm_num[a]
lemma e_coeff(n:ℕ):PowerSeries.coeff n E=correction n:=by
 rw[E,map_sub,PowerSeries.coeff_one,PowerSeries.coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
 simp only[P,A,PowerSeries.coeff_mk,correction]
lemma rec(n:ℕ):PowerSeries.coeff n B=c n + ∑i∈range (n+1),correction i * PowerSeries.coeff (n-i) B:=by
 have id:B=P+E*B:=by rw[E,sub_mul,one_mul,mul_assoc,inverse_identity,mul_one];ring
 nth_rw 1[id];rw[map_add,PowerSeries.coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,P,PowerSeries.coeff_mk];simp only[e_coeff]
theorem bound(n:ℕ):|PowerSeries.coeff n B|≤8:=by
 induction n using Nat.strong_induction_on with
 |h n ih=>
  rw[rec n]
  have hi:∑i∈range (n+1),|correction i * PowerSeries.coeff (n-i) B|≤
       (∑i∈range (n+1),|correction i|)*8:=by
    rw[Finset.sum_mul];apply sum_le_sum;intro i hm
    by_cases zi:i=0
    · subst i;rw[show correction 0=0 by decide +kernel,zero_mul,abs_zero,zero_mul]
    · rw[abs_mul];exact mul_le_mul_of_nonneg_left (ih _ (by have h:=mem_range.mp hm;omega)) (abs_nonneg _)
  have h₁:=abs_add_le (c n) (∑i∈range (n+1),correction i * PowerSeries.coeff (n-i) B)
  have h₂:=Finset.abs_sum_le_sum_abs (fun i=>correction i*PowerSeries.coeff (n-i) B) (range (n+1))
  linarith only[h₁,h₂,hi,c_bound n,total_error (n+1)]
def b(n:ℕ):ℚ:=PowerSeries.coeff n B/9^n
theorem coeff_bound(n:ℕ):|b n|≤8/3^(2*n):=by
 unfold b;rw[abs_div,abs_of_nonneg (by positivity:0≤(9:ℚ)^n),pow_mul]
 norm_num;gcongr;exact bound n
#print axioms coeff_bound
end
end SphericalDesigns.Construction.PolarSinc
