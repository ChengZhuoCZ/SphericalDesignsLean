import SphericalDesigns.PolarSincInverse
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.Normed.Ring.InfiniteSum
namespace SphericalDesigns.Construction.PolarSinc
open Real Finset PowerSeries
noncomputable section
set_option maxHeartbeats 1800000
lemma a_bounded(n:ℕ):|a n|≤2:=by
 by_cases h:n<16
 · have z:∀i:Fin 16,|a i|≤2:=by decide +kernel
   exact z ⟨n,h⟩
 · exact (geom_a (by omega)).trans ((pow_le_one₀ (by norm_num) (by norm_num)).trans (by norm_num))
def polarScale(x:ℝ):ℝ:=x^2/9
lemma scale_lt{x:ℝ}(h:|x|<3):|polarScale x|<1:=by
 unfold polarScale;rw[abs_of_nonneg (by positivity)];have h₂:=mul_self_lt_mul_self (abs_nonneg x) h;apply (div_lt_iff₀ (by norm_num:0<(9:ℝ))).mpr; nlinarith [sq_abs x]
lemma driver(x:ℝ): HasSum (fun n:ℕ=>(a n:ℝ)*(polarScale x)^n) (Real.sinc x):=by
 by_cases hz:x=0
 · subst x;convert hasSum_ite_eq 0 (1:ℝ) using 1
   · funext n;cases n <;>norm_num[a,polarScale]
   · rw[Real.sinc_zero]
 · rw[Real.sinc_of_ne_zero hz]
   convert (Real.hasSum_sin x).div_const x using 1
   funext n;unfold a polarScale;push_cast;rw[div_pow,←pow_mul,pow_succ];field_simp;ring_nf;simpa only [neg_one_mul] using mul_pow (-1:ℝ) 9 n
lemma geom_sum {f:ℕ→ℚ}{M:ℝ}(hf:∀n,|(f n:ℝ)|≤M){u:ℝ}(hu:|u|<1):
 Summable (fun n:ℕ=>‖(f n:ℝ)*u^n‖):=by
 apply Summable.of_nonneg_of_le (fun _=>norm_nonneg _) _ ((summable_geometric_of_lt_one (abs_nonneg _) hu).mul_left M)
 intro n;rw[Real.norm_eq_abs,abs_mul,abs_pow];exact mul_le_mul_of_nonneg_right (hf n) (by positivity)
lemma ab_convolve(n:ℕ):
 ∑k∈range (n+1),a k*PowerSeries.coeff (n-k) B=if n=0 then 1 else 0:=by
 have p:=congrArg (PowerSeries.coeff n) inverse_identity
 rw[PowerSeries.coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,PowerSeries.coeff_one] at p
 simpa only[A,PowerSeries.coeff_mk] using p
theorem true_reciprocal{x:ℝ}(hx:|x|<3):
 HasSum (fun n:ℕ=>(b n:ℝ)*x^(2*n)) ((Real.sinc x)⁻¹):=by
 let u:=polarScale x
 have hu:|u|<1:=scale_lt hx
 have na:=geom_sum (f:=a) (M:=2) (fun n=>by exact_mod_cast a_bounded n) hu
 have nb:=geom_sum (f:=fun n=>PowerSeries.coeff n B) (M:=8) (fun n=>by exact_mod_cast bound n) hu
 have prod:=tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm na nb
 have cv(n:ℕ):∑k∈range (n+1),((a k:ℝ)*u^k)*(((PowerSeries.coeff (n-k) B:ℚ):ℝ)*u^(n-k))=if n=0 then 1 else 0:=by
  have q:(∑k∈range (n+1),(a k:ℝ)*((PowerSeries.coeff (n-k) B:ℚ):ℝ))= if n=0 then 1 else 0:=by
   have h:=congrArg (fun z:ℚ=>(z:ℝ)) (ab_convolve n)
   push_cast at h
   split_ifs at h ⊢ <;> simp_all
  calc
   _ = (∑k∈range (n+1),(a k:ℝ)*((PowerSeries.coeff (n-k) B:ℚ):ℝ))*u^n:=by
      rw[Finset.sum_mul];apply sum_congr rfl;intro k hk
      have e:k+(n-k)=n:=by have h:=mem_range.mp hk;omega
      calc
       _ = ((a k:ℝ)*((PowerSeries.coeff (n-k) B:ℚ):ℝ))*(u^k*u^(n-k)):=by ring
       _ = _:=by rw[←pow_add,e]
   _ = _:=by rw[q];split_ifs with h <;> simp_all
 simp_rw[cv] at prod
 rw[tsum_ite_eq 0] at prod
 rw[(driver x).tsum_eq] at prod
 have et:(∑'n:ℕ,((PowerSeries.coeff n B:ℚ):ℝ)*u^n)=(Real.sinc x)⁻¹:=by
  have nz:(Real.sinc x)≠0:=left_ne_zero_of_mul_eq_one prod
  apply mul_left_cancel₀ nz;rw[prod,mul_inv_cancel₀ nz]
 rw[←et]
 apply nb.of_norm.hasSum.congr
 intro t;apply Finset.sum_congr rfl;intro n hn;unfold b u polarScale;push_cast;rw[div_pow,←pow_mul];ring
#print axioms true_reciprocal
end
end SphericalDesigns.Construction.PolarSinc
