import SphericalDesigns.PolarEnergy
import Mathlib.Analysis.SumIntegralComparisons
namespace SphericalDesigns.Construction.Transition
noncomputable section
open Finset Real MeasureTheory

/-- Exact factor 1/(p+1) in the discrete power sum. The upper frequency
L is not present, because the manuscript allows only degrees ≤ L−1. -/
theorem power_sum (L p:ℕ)(hL:0<L) :
    (∑k∈range L, ((k:ℝ)/L)^p) ≤ (L:ℝ)/(p+1):=by
  have monot : MonotoneOn (fun x:ℝ=>x^p) (Set.Icc (0:ℝ) (0+L)) :=
    fun x hx y _ hxy => pow_le_pow_left₀ hx.1 hxy p
  have h:=monot.sum_le_integral
  simp only[zero_add,integral_pow,zero_pow (Nat.succ_ne_zero p),sub_zero] at h
  simp only[div_pow,←Finset.sum_div]
  have l:(0:ℝ)<L:=by exact_mod_cast hL
  apply (div_le_iff₀ (pow_pos l _)).mpr
  calc _≤(L:ℝ)^(p+1)/(p+1):=by convert h using 1 <;> simp
       _=_:=by rw[pow_succ];ring

/-- Cauchy for one side of the signed frequency spectrum, with the
actual derivative multiplier |k/L|^p rather than the constant bound 1. -/
theorem derivative_energy (L p:ℕ)(hL:0<L)(A f:ℕ→ℝ)
    (hb:∀k∈range L,|f k|≤|A k| *((k:ℝ)/L)^p):
    (∑k∈range L, f k)^2≤((L:ℝ)/(2*p+1))*∑k∈range L, (A k)^2:=by
  let S:=range L
  let b:=fun k:ℕ=>((k:ℝ)/L)^p
  have bb:∀k,0≤b k:=by intro k;dsimp[b];positivity
  have maj:|∑k∈S,f k|≤∑k∈S,|A k| *b k:=(abs_sum_le_sum_abs ..).trans (sum_le_sum hb)
  have rhs:0≤∑k∈S,|A k| *b k:=sum_nonneg (fun i _=>mul_nonneg (abs_nonneg _) (bb _))
  have j: (∑k∈S,f k)^2≤(∑k∈S,|A k| *b k)^2:=by nlinarith [sq_le_sq₀ (abs_nonneg _) rhs |>.mpr maj,sq_abs (∑k∈S,f k)]
  have h:=Finset.sum_mul_sq_le_sq_mul_sq S (fun k=>|A k|) b
  simp only[sq_abs] at h
  have eq (k:ℕ):(b k)^2=((k:ℝ)/L)^(2*p):=by dsimp[b];rw[←pow_mul,Nat.mul_comm]
  simp_rw[eq] at h
  have u:=power_sum L (2*p) hL
  push_cast at u
  exact (j.trans h).trans ((mul_le_mul_of_nonneg_left u (sum_nonneg (fun i _=>sq_nonneg _))).trans_eq (mul_comm ..))

/-- For p=10 the two 1/(2p+1) factors come from distinct places:
the spectral derivative estimate and integration inside the two caps. -/
lemma polar_saving : 1 ≤ (1-PolarSampling.capRatio 10 (24/5)/21)*
      ((24/5:ℝ)*(1-((24/5)/950)^2/4))*(219/1000):=by
  norm_num[PolarSampling.capRatio,Nat.factorial]
end
end SphericalDesigns.Construction.Transition
