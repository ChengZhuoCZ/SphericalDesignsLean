import SphericalDesigns.PolarBinomialSeries
namespace SphericalDesigns.Polar.BinomialSeed
open Finset
noncomputable section
set_option maxHeartbeats 600000

/-- Alternating finite tail starting with a positive sign. -/
def altern(b:ℕ→ℝ)(j:ℕ):ℕ→ℝ
 | 0 =>0
 | k+1 =>b j-altern b (j+1) k
lemma altern_bound(b:ℕ→ℝ)(T:ℕ)(non:∀k,0≤b k)(mono:∀k,T≤k→b (k+1)≤b k):
 ∀k j,T≤j→0≤altern b j k ∧ altern b j k≤b j:=by
 intro k;induction k with
 |zero=>intro j _;exact ⟨le_rfl,non j⟩
 |succ k ih=>
  intro j hj
  have hh:=ih (j+1) (by omega)
  simp only[altern];constructor <;>linarith only[hh.1,hh.2,mono j hj]
lemma altern_sum(b:ℕ→ℝ)(j k:ℕ):altern b j k=∑i∈range k,(-1:ℝ)^i*b (j+i):=by
 induction k generalizing j with
 |zero=>simp[altern]
 |succ k ih=>
  rw[altern,sum_range_succ',ih]
  simp only[pow_zero,one_mul,Nat.add_zero,pow_succ]
  rw[sum_congr rfl (fun i (_:i∈range k)=>show (-1:ℝ)^i*(-1)*b (j+(i+1)) = -((-1:ℝ)^i*b (j+1+i)) by rw[show j+(i+1)=j+1+i by omega];ring),sum_neg_distrib];ring

lemma term_step(n m T k:ℕ){u:ℝ}(u0:0≤u)(hk:T≤k)
 (cut:((n:ℝ)+1)^2*u≤((T:ℝ)+1)*(m+T+1)):
 coeff n m (k+1)*u^(k+1)≤coeff n m k*u^k:=by
 let den:=((k:ℝ)+1)*(m+k+1)
 have denP:0<den:=by dsimp[den];positivity
 have hp:0≤coeff n m k*u^k:=mul_nonneg (coeff_nonnegative ..) (pow_nonneg u0 _)
 have hk':(T:ℝ)≤k:=by exact_mod_cast hk
 have bound:((n:ℝ)-(m+k))*(n+(m+k)+1)≤((n:ℝ)+1)^2:=by
  nlinarith only[sq_nonneg ((m:ℝ)+k),(Nat.cast_nonneg n:0≤(n:ℝ)),(Nat.cast_nonneg m:0≤(m:ℝ)),(Nat.cast_nonneg k:0≤(k:ℝ))]
 have increase:((T:ℝ)+1)*(m+T+1)≤den:=by dsimp[den];exact mul_le_mul (by linarith only[hk']) (by linarith only[hk']) (by positivity) (by positivity)
 have c:=mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_right bound u0).trans (cut.trans increase)) hp
 apply (mul_le_mul_left denP).mp
 calc den*(coeff n m (k+1)*u^(k+1))=(((n:ℝ)-(m+k))*(n+(m+k)+1)*u)*(coeff n m k*u^k):=by
       dsimp[den];rw[pow_succ];linear_combination (u^k*u)*recurrence n m k
      _≤_:=c

/-- Finite alternating polynomials only, including a zero last coefficient;
no asymptotic convergence, Bessel comparison or external evaluation. -/
theorem first_omitted(n m T:ℕ)(low:T≤n+1){u:ℝ}(u0:0≤u)
 (cut:((n:ℝ)+1)^2*u≤((T:ℝ)+1)*(m+T+1)):
 |rawWave m n (1-2*u)-(∑k∈range T,(-u)^k*coeff n m k)|≤coeff n m T*u^T:=by
 let b:=fun k=>coeff n m k*u^k
 have e:=altern_bound b T (fun k=>mul_nonneg (coeff_nonnegative ..) (pow_nonneg u0 _)) (fun k h=>term_step n m T k u0 h cut) (n+1-T) T le_rfl
 rw[true_series,←sum_range_add_sum_Ico (f:=fun k=>(-u)^k*coeff n m k) low,add_sub_cancel_left,sum_Ico_eq_sum_range]
 have eq:(∑k∈range (n+1-T),(-u)^(T+k)*coeff n m (T+k))=(-1:ℝ)^T*altern b T (n+1-T):=by
  rw[altern_sum,mul_sum];apply sum_congr rfl;intro k _
  dsimp[b];rw[show -u=(-1)*u by ring,mul_pow,pow_add,pow_add];ring
 rw[eq,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul,abs_of_nonneg e.1]
 exact e.2
#print axioms first_omitted
end
end SphericalDesigns.Polar.BinomialSeed
