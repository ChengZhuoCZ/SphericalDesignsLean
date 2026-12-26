import SphericalDesigns.Bridge.Rounding
import SphericalDesigns.LatitudeError
import SphericalDesigns.PolarPhysicalGridBridge

/-! The unrounded moment of p. 6, with all signed frequencies. The raw
expression is used only for even k, so its displayed poles cannot occur. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Latitude.Kernel.Characteristic.Wide.PolarGrid
open SphericalDesigns.Grid
open Complex (I)
noncomputable section
set_option maxHeartbeats 1500000
variable {L n : ℕ} {i : Fin 26} {k : ℤ}

def quarter (L n : ℕ) : ℝ := π / (2*ratio L n)
def firstMoment (L n : ℕ) : ℝ := xStar L (quarter L n) (1/L)
def unrounded (L n : ℕ) : Field n :=
  fun b j => if b then firstMoment L n * cos (centerAt L (2*n+1) j/L) else 0

def desired (L : ℕ) (k : ℤ) : ℝ :=
  (L:ℝ)^2*(if Even k then 1/(1-(k:ℝ)^2) else 0)

lemma quarter_eq (lp : 0 < (L:ℝ)) (n : ℕ) :
    quarter L n = mesh L (2*n+1)/4 := by
  unfold quarter ratio mesh Tperiod
  field_simp
  ring

lemma quarter_range (g : Counts.Grid L n i) : 7/5 ≤ quarter L n ∧ quarter L n ≤ 149/100 := by
  rw [quarter_eq g.positive]
  constructor <;> linarith only [g.spacing.1,g.spacing.2]

lemma as_angle (lp : 0 < (L:ℝ)) (n j : ℕ) :
    centerAt L (2*n+1) j / L = sampleθ n j := by
  rw [center_eq]
  unfold mesh Tperiod sampleθ pitch
  push_cast
  field_simp

lemma as_step (lp : 0 < (L:ℝ)) (n : ℕ) :
    quarter L n * (1/L:ℝ) = Counts.step n := by
  unfold quarter ratio Counts.step
  field_simp

lemma as_scoef (lp : 0 < (L:ℝ)) (n : ℕ) (k : ℤ) :
    sfun (quarter L n) ((k:ℝ)/L) = Scoef n k := by
  have e : quarter L n * ((k:ℝ)/L) = (k:ℝ)*pitch n/4 := by
    unfold quarter ratio pitch
    push_cast
    field_simp
    <;> ring
  rw [sfun,e];rfl

lemma as_preliminary (lp : 0 < (L:ℝ)) (n : ℕ) (k : ℤ) :
    rest L n (k/L) (nominalMass L n) + observe L n (k/L) (unrounded L n) =
    preliminary n k (cPrime L (quarter L n) (1/L)) (k/L*firstMoment L n) (cos (k/L/2)) := by
  have nl : 0 < L := by exact_mod_cast lp
  rw [preliminary,←Fin.sum_univ_eq_sum_range,mul_sum]
  change (∑ j : Fin n, (_ : ℂ)).re + (∑ j : Fin n, ψ L n (k/L) j *
    evaluate (k/L) (unrounded L n true j) (unrounded L n false j)).re = _
  rw [Complex.re_sum,Complex.re_sum,←sum_add_distrib]
  apply sum_congr rfl
  intro j _
  have θ : sampleθ n j = (4*(j.val:ℝ)+3)*Counts.step n :=
    (as_angle lp n j).symm.trans (center_angle nl n j)
  have e : k/L * centerAt L (2*n+1) j = (k:ℝ)*sampleθ n j := by rw [←as_angle lp];ring
  simp only [ψ,e,unrounded,if_true,Bool.false_eq_true,if_false,as_angle lp,
    nominal_angle nl,←θ,cPrime,as_step lp,evaluate,linFrequency,Complex.ofReal_zero,mul_zero,add_zero,
    show 1/2*(k/L:ℝ) = k/L/2 by ring]
  have h (z : ℝ) : (wave z).im = sin z := by simp [wave,Complex.exp_im]
  simp only [Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,
    Complex.I_re,Complex.I_im,wave_re,h]
  ring

theorem preliminary_difference (g : Counts.Grid L n i) (hk : k.natAbs ≤ L-1) :
    rest L n (k/L) (nominalMass L n) + observe L n (k/L) (unrounded L n) =
      desired L k + if Even k then 2*rawD L (quarter L n) (1/L) (k/L) else 0 := by
  have p := g.positive
  have h := g.ratios.1
  have z := g.large
  have a : |1+k| < 2*(n:ℤ)+1 := by rw [abs_lt];omega
  have b : |1-k| < 2*(n:ℤ)+1 := by rw [abs_lt];omega
  rw [as_preliminary p,desired]
  rcases Int.even_or_odd k with ev|od
  · rw [if_pos ev,if_pos ev,preliminary_even _ ev _ _ _ a b,rawD,
      show 1/L+(k/L:ℝ) = ((1+k:ℤ):ℝ)/L by push_cast;ring,
      show 1/L-(k/L:ℝ) = ((1-k:ℤ):ℝ)/L by push_cast;ring,as_scoef p,as_scoef p]
    rw [show 1/(2*((1/L:ℝ)^2-(k/L:ℝ)^2)) = (L:ℝ)^2/(2*(1-(k:ℝ)^2)) by
      rw [div_pow,div_pow,one_pow,←sub_div,←mul_div_assoc,div_div_eq_mul_div,one_mul],div_mul_eq_div_div]
    unfold firstMoment
    ring
  · rw [if_neg (Int.not_even_iff_odd.mpr od),if_neg (Int.not_even_iff_odd.mpr od),
      preliminary_odd _ od _ _ _ a b,mul_zero,add_zero]

end
end SphericalDesigns.Construction.Bridge
