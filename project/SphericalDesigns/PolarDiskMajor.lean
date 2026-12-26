import SphericalDesigns.PolarSincHolomorphic
namespace SphericalDesigns.Construction.PolarSinc
open Complex Finset PowerSeries
noncomputable section
set_option maxHeartbeats 1400000
def dweight(n:ℕ):ℝ:=if n=0 then 0 else |(weighted n:ℝ)| * (2*(n:ℝ)-1)/9*(81/100:ℝ)^(n-1)
def lweight(n:ℕ):ℝ:=|(weighted n:ℝ)| * (81/100:ℝ)^n
lemma finite_L : (∑ n∈range 49,lweight n)<633/100:=by
 have e:(∑ n∈range 49,lweight n)=((∑ n∈range 49,weight n:ℚ):ℝ):=by
  push_cast;apply sum_congr rfl;intro n hn
  simp only[lweight,weighted,first49 n (mem_range.mp hn),weight,Rat.cast_mul,Rat.cast_abs,Rat.cast_pow,Rat.cast_div,Rat.cast_ofNat]
 rw[e];simpa only[Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_lt (K:=ℝ)).mpr finite_disk
lemma finite_D : (∑ n∈range 49,dweight n)<103/20:=by
 have e:(∑ n∈range 49,dweight n)=((∑ n∈range 49,derivativeWeight n:ℚ):ℝ):=by
  push_cast;apply sum_congr rfl;intro n hn;unfold dweight derivativeWeight weighted
  rw[first49 n (mem_range.mp hn)];split_ifs <;> push_cast <;>rfl
 rw[e];simpa only[Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_lt (K:=ℝ)).mpr finite_derivative
lemma wBound(n:ℕ):|(weighted n:ℝ)|≤8:=by exact_mod_cast bound n
lemma derivTail_step(n:ℕ)(hn:49≤n):
 (2*((n:ℝ)+1)-1)*(81/100:ℝ)^n ≤ (5/6)*((2*(n:ℝ)-1)*(81/100:ℝ)^(n-1)):=by
 have nh:(49:ℝ)≤n:=by exact_mod_cast hn
 have e:n=n-1+1:=by omega
 rw[show (81/100:ℝ)^n=(81/100:ℝ)^(n-1)*(81/100) by rw[←pow_succ,←e]]
 have z:(2*((n:ℝ)+1)-1)*(81/100)≤(5/6)*(2*(n:ℝ)-1):=by linarith
 convert mul_le_mul_of_nonneg_right z (show 0≤(81/100:ℝ)^(n-1) by positivity) using 1 <;>ring
lemma majorD(n:ℕ):
 (2*((49+n:ℕ):ℝ)-1)*(81/100:ℝ)^(49+n-1) ≤ (97*(81/100:ℝ)^48)*(5/6)^n:=by
 induction n with
 |zero=>norm_num
 |succ n ih=>
   have h:=derivTail_step (49+n) (by omega)
   have eq:(49+(n+1))-1=49+n:=by omega
   rw[pow_succ (5/6:ℝ) n,eq];push_cast at h ih ⊢
   convert h.trans (mul_le_mul_of_nonneg_left ih (by norm_num:0≤(5/6:ℝ))) using 1 <;>push_cast <;>ring
lemma dmajor(n:ℕ):
 dweight (n+49)≤(8/9*(97*(81/100:ℝ)^48))*(5/6)^n:=by
 rw[Nat.add_comm n 49];unfold dweight;rw[if_neg (by omega)]
 have np:0≤2*((49+n:ℕ):ℝ)-1:=by push_cast;linarith only[Nat.cast_nonneg (α:=ℝ) n]
 have a:=mul_le_mul_of_nonneg_left (majorD n) (by norm_num:0≤(8/9:ℝ))
 have v:=mul_le_mul_of_nonneg_right (wBound (49+n)) (mul_nonneg np (show 0≤(81/100:ℝ)^(49+n-1) by positivity))
 linarith only[a,v]
lemma lmajor(n:ℕ):lweight (n+49)≤(8*(81/100:ℝ)^49)*(81/100)^n:=by
 unfold lweight;rw[pow_add];have u:=mul_le_mul_of_nonneg_right (wBound (n+49)) (show 0≤(81/100:ℝ)^n*(81/100)^49 by positivity);convert u using 1 <;>ring
lemma disk_major : Summable lweight ∧ (∑' n,lweight n)<7:=by
 have g:=summable_geometric_of_lt_one (by norm_num:0≤(81/100:ℝ)) (by norm_num)
 have s:=Summable.of_nonneg_of_le (fun n=>show 0≤lweight (n+49) by unfold lweight;positivity) lmajor (g.mul_left _)
 have sum:=s.tsum_le_tsum lmajor (g.mul_left _)
 rw[tsum_mul_left,tsum_geometric_of_lt_one (by norm_num) (by norm_num)] at sum
 have tot:Summable lweight:=(summable_nat_add_iff 49).mp s
 refine ⟨tot,?_⟩
 rw[←tot.sum_add_tsum_nat_add 49];linarith only[finite_L,sum]
lemma disk_derivative_major : Summable dweight ∧ (∑' n,dweight n)<26/5:=by
 have g:=summable_geometric_of_lt_one (by norm_num:0≤(5/6:ℝ)) (by norm_num)
 have dp(n:ℕ):0≤dweight (n+49):=by
  unfold dweight;rw[if_neg (by omega)]
  have p:0≤2*((n+49:ℕ):ℝ)-1:=by push_cast;linarith only[Nat.cast_nonneg (α:=ℝ) n]
  exact mul_nonneg (div_nonneg (mul_nonneg (abs_nonneg _) p) (by norm_num)) (by positivity)
 have s:=Summable.of_nonneg_of_le dp dmajor (g.mul_left _)
 have sum:=s.tsum_le_tsum dmajor (g.mul_left _)
 rw[tsum_mul_left,tsum_geometric_of_lt_one (by norm_num) (by norm_num)] at sum
 have tot:Summable dweight:=(summable_nat_add_iff 49).mp s
 refine ⟨tot,?_⟩
 rw[←tot.sum_add_tsum_nat_add 49];linarith only[finite_D,sum]
theorem actual_disk(z:ℂ)(hz:‖z‖≤27/10):‖(sincC z)⁻¹‖<7:=by
 have u:‖cscale z‖≤81/100:=by unfold cscale;rw[norm_div,norm_pow,Complex.norm_ofNat];nlinarith[norm_nonneg z]
 have p(n:ℕ):‖(weighted n:ℂ)*cscale z^n‖≤lweight n:=by
   rw[norm_mul,Complex.norm_ratCast,norm_pow];exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) u _) (abs_nonneg _)
 have zsum:=weighted_sum z (by linarith)
 rw[←zsum.tsum_eq];have s:=Summable.of_nonneg_of_le (fun _=>norm_nonneg _) p disk_major.1
 exact (norm_tsum_le_tsum_norm s).trans_lt ((s.tsum_le_tsum p disk_major.1).trans_lt disk_major.2)
#print axioms actual_disk
#print axioms disk_derivative_major
end
end SphericalDesigns.Construction.PolarSinc
