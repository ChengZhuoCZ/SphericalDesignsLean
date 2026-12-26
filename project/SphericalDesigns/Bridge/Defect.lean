import SphericalDesigns.Bridge.Mirror
import SphericalDesigns.Bridge.Regular

/-! Action of the exact unrounded correction. We first work with the
removable analytic continuation, and substitute the rational expression
only at k ≠ ±1. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel PolarSinc SphericalDesigns.Mask.Tail
open Latitude.Kernel.Characteristic.Wide.PolarGrid
open Complex (I)
noncomputable section
set_option maxHeartbeats 1800000
variable {L n : ℕ} {i : Fin 26} {k : ℤ}

def defect (L n : ℕ) : Whole n := column n (coeffs (polarFn L n)) 0
def both (L n : ℕ) : Whole n := defect L n + flip n (defect L n)

lemma scaled_initial (lp : 0 < (L:ℝ)) (n : ℕ) (u : ℝ) :
    wave (u * position L n 0) * Complex.exp (-3*I*(π:ℂ)*((u/ratio L n:ℝ):ℂ)/2) = 1 := by
  have h : u * position L n 0 = 3*π*(u/ratio L n)/2 := by
    simp only [position,Int.cast_zero,zero_add,← show 4*quarter L n =
      SphericalDesigns.Wind.mesh L (2*n+1) by rw [quarter_eq lp];ring,quarter]
    ring
  rw [wave,← Complex.exp_add,h]
  convert Complex.exp_zero using 2
  push_cast
  ring

lemma polar_action (g : Counts.Grid L n i) (u : ℝ) :
    wave (u * position L n 0) * (I*(u:ℂ)*smoothRequest L n u) =
      -dExt (quarter L n) (1/L:ℝ) (firstMoment L n) u := by
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  obtain ⟨p,v⟩ := quarter_range g
  have z : dExt (quarter L n) (1/L:ℝ) (firstMoment L n) 0 = 0 := physical_zero l p v
  have q : (u:ℂ)*quotient (quarter L n) (1/L:ℝ) (firstMoment L n) u =
      dExt (quarter L n) (1/L:ℝ) (firstMoment L n) u := by
    by_cases h : u = 0
    · rw [h,Complex.ofReal_zero,zero_mul,z]
    have a := Complex.ofReal_ne_zero.mpr h
    rw [quotient_away a z,mul_div_cancel₀ _ a]
  rw [smoothRequest,smoothG,←firstMoment,←Complex.ofReal_mul,mul_div_cancel₀ _ (params g).1.ne']
  let r := quotient (quarter L n) (1/L:ℝ) (firstMoment L n) u
  let a := wave (u*position L n 0)
  let b := Complex.exp (-3*I*(π:ℂ)*((u/ratio L n:ℝ):ℂ)/2)
  change a * (I*(u:ℂ)*(I*b*r)) = _
  rw [show a * (I*(u:ℂ)*(I*b*r)) = I^2*(a*b)*((u:ℂ)*r) by ring,
    show a*b = 1 from scaled_initial g.positive n u, Complex.I_sq,mul_one,neg_one_mul]
  exact congrArg Neg.neg q

lemma full_defect (g : Counts.Grid L n i) (hk : k.natAbs ≤ L-1) :
    full L n k (defect L n) =
      -(dExt (quarter L n) (1/L:ℝ) (firstMoment L n) (k/L:ℝ)).re := by
  rw [defect,(polar_series g).read g.positive,polar_eq g _ (rep_mem n k),
    polar_eq g _ (rep_mem n k),request_eq g hk,polar_action g,Complex.neg_re]

lemma actual_even (g : Counts.Grid L n i) (ev : Even k) :
    dExt (quarter L n) (1/L:ℝ) (firstMoment L n) (k/L:ℝ) =
      (rawD L (quarter L n) (1/L) (k/L):ℂ) := by
  have lp := g.positive
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  have p := (quarter_range g).1
  have h : 0 < 1/(L:ℝ) := by positivity
  have v := d0_real h.le (one_div_le_one_div_of_le (by norm_num) l)
  apply actual_decomp _ _ _ _ (by linarith only [p]) h.ne' (by linarith only [v])
  · rw [← add_div]
    apply div_ne_zero _ lp.ne'
    have nz : k+1 ≠ 0 := by obtain ⟨j,rfl⟩ := ev;omega
    exact_mod_cast nz
  · rw [← sub_div]
    apply div_ne_zero _ lp.ne'
    have nz : k-1 ≠ 0 := by obtain ⟨j,rfl⟩ := ev;omega
    exact_mod_cast nz

theorem correct_unrounded (g : Counts.Grid L n i) (hk : k.natAbs ≤ L-1) :
    rest L n (k/L) (nominalMass L n) + observe L n (k/L) (unrounded L n) +
      full L n k (both L n) = desired L k := by
  rw [preliminary_difference g hk,both,map_add,full_flip g.positive]
  rcases Int.even_or_odd k with e|o
  · rw [e.neg_one_zpow,if_pos e,full_defect g hk,actual_even g e,Complex.ofReal_re]
    ring
  · rw [o.neg_one_zpow,if_neg (Int.not_even_iff_odd.mpr o)]
    ring

end
end SphericalDesigns.Construction.Bridge
