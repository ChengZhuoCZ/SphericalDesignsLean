import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
namespace SphericalDesigns.Polar
open Finset Real
noncomputable section
/-- Exact discrete integral bound used to sum over the *degree* at fixed
Fourier order: no loss in the constant 1/m. -/
lemma binomial_step(n:ℕ){x:ℝ}(p:0≤x):
 ((n:ℝ)+1)*x^n + x^(n+1) ≤ (x+1)^(n+1):=by
 induction n with
 |zero=>simp <;>ring_nf <;>rfl
 |succ n ih=>
  have h:=mul_le_mul_of_nonneg_right ih (add_nonneg p zero_le_one)
  have z:=mul_nonneg (add_nonneg (Nat.cast_nonneg n) zero_le_one) (pow_nonneg p n)
  rw[pow_succ (x+1) (n+1)]
  simp only[Nat.cast_succ,pow_succ x] at *
  nlinarith only[h,z]
theorem power_sum_cap(n L:ℕ):((n:ℝ)+1)*(∑i∈range L,(i:ℝ)^n) ≤ (L:ℝ)^(n+1):=by
 induction L with
 |zero=>simp
 |succ L ih=>
  rw[sum_range_succ,mul_add,Nat.cast_succ]
  linarith only[ih,binomial_step n (Nat.cast_nonneg L)]
theorem fixed_mode_cap{L n:ℕ}(lp:0<L)(a:ℝ)(ap:0≤a)(Q:ℕ→ℝ)
 (hc:∀ℓ∈Ico (n+1) L,Q ℓ^2≤(2*(ℓ:ℝ)+1)*((ℓ:ℝ)/L*a)^(n+1)):
 (∑ℓ∈Ico (n+1) L,Q ℓ^2/((ℓ:ℝ)*(ℓ+1))) ≤ 2/((n:ℝ)+1)*a^(n+1):=by
 let c:ℝ:=2*a^(n+1)/(L:ℝ)^(n+1)
 have posL:0<(L:ℝ):=by exact_mod_cast lp
 have cp:0≤c:=by dsimp[c];positivity
 have one(ℓ:ℕ)(h:ℓ∈Ico (n+1) L):
     Q ℓ^2/((ℓ:ℝ)*(ℓ+1))≤c*(ℓ:ℝ)^n:=by
  have i0:0<(ℓ:ℝ):=by exact_mod_cast (show 0<ℓ by have g:=(mem_Ico.mp h).1;omega)
  have ax:=pow_nonneg (show 0≤(ℓ:ℝ)/L*a by positivity) (n+1)
  calc _≤(2*(ℓ:ℝ)+1)*((ℓ:ℝ)/L*a)^(n+1)/((ℓ:ℝ)*(ℓ+1)):=
      div_le_div_of_nonneg_right (hc ℓ h) (by positivity)
       _≤(2*((ℓ:ℝ)+1))*((ℓ:ℝ)/L*a)^(n+1)/((ℓ:ℝ)*(ℓ+1)):=
          div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (by linarith) ax) (by positivity)
       _=c*(ℓ:ℝ)^n:=by
          dsimp[c];rw[mul_pow,div_pow,pow_succ (ℓ:ℝ)]
          field_simp [i0.ne',posL.ne',(show (ℓ:ℝ)+1≠0 by positivity)] <;>ring
 have sub:(Ico (n+1) L)⊆range L:=by intro k hk;exact mem_range.mpr (mem_Ico.mp hk).2
 have sm:=sum_le_sum_of_subset_of_nonneg (f:=fun k:ℕ=>(k:ℝ)^n) sub (fun i _ _=>pow_nonneg (Nat.cast_nonneg i) n)
 calc _ ≤ ∑ℓ∈Ico (n+1) L,c*(ℓ:ℝ)^n:=sum_le_sum one
      _=c*(∑ℓ∈Ico (n+1) L,(ℓ:ℝ)^n):=(mul_sum ..).symm
      _≤c*((L:ℝ)^(n+1)/((n:ℝ)+1)):=by
        apply mul_le_mul_of_nonneg_left _ cp
        apply sm.trans;apply (le_div_iff₀ (by positivity)).mpr
        simpa only[mul_comm ((n:ℝ)+1)] using power_sum_cap n L
      _=_:=by dsimp[c];field_simp [posL.ne'] <;>ring
#print axioms fixed_mode_cap
end
end SphericalDesigns.Polar
