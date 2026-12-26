import SphericalDesigns.Bridge.Pulse
import SphericalDesigns.Bridge.Mirror

/-! The two exact null columns and their absolute summability. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel Operator Characteristic Pulse Filter
noncomputable section
set_option maxHeartbeats 1300000
variable {n L : ℕ} {i : Fin 26} {k : ℤ}

theorem pulse_tail (g : Counts.Grid L n i) (s : Bool) (hk : 125 ≤ |k|) :
    ‖coeffs (pulseFn (ratio L n)) s k‖ ≤ tailConst/|(k:ℝ)|^12 := by
  rw [pulse_coeff]
  let a := ratio L n
  have ha : |a/2| ≤ 53/100 := by
    rw [abs_of_pos (by unfold a;linarith only [(params g).1])]
    unfold a;linarith only [(params g).2.1]
  have p := single_tail ha hk
  have m := single_tail (show |-(a/2)| ≤ 53/100 by simpa only [abs_neg] using ha) hk
  have hk' : (125:ℝ) ≤ |(k:ℝ)| := by exact_mod_cast hk
  apply (le_div_iff₀ (by positivity)).mpr
  rw [mul_comm,actual_anchor]
  let x := pulseFT (ν (k-8) (a/2))
  let y := pulseFT (ν (k-8) (-(a/2)))
  change |(k:ℝ)|^12*‖x‖ ≤ tailConst/2 at p
  change |(k:ℝ)|^12*‖y‖ ≤ tailConst/2 at m
  have d : 0 ≤ |(k:ℝ)|^12 := by positivity
  cases s
  · change |(k:ℝ)|^12*‖(x+y)/2‖ ≤ tailConst
    rw [norm_div,Complex.norm_two,mul_div_assoc']
    have z := mul_le_mul_of_nonneg_left (norm_add_le x y) d
    rw [mul_add] at z
    have zz : 0 ≤ tailConst := by norm_num [tailConst]
    linarith only [p,m,z,zz]
  · change |(k:ℝ)|^12*‖y-x‖ ≤ tailConst
    have z := mul_le_mul_of_nonneg_left (norm_sub_le y x) d
    rw [mul_add] at z
    linarith only [p,m,z]

theorem pulse_series (g : Counts.Grid L n i) :
    Series (coeffs (pulseFn (ratio L n))) (symbol (pulseFn (ratio L n))) := by
  have h (s : Bool) : Summable fun l => ‖coeffs (pulseFn (ratio L n)) s l‖ := by
    apply Summable.of_norm_bounded_eventually
      ((Real.summable_one_div_int_pow.mpr (by decide : 1 < 12)).mul_left tailConst)
    filter_upwards [(Set.finite_Icc (-125:ℤ) 125).compl_mem_cofinite] with l hl
    have u : 125 ≤ |l| := by
      simp only [Set.mem_compl_iff,Set.mem_Icc] at hl
      exact le_of_not_gt (fun h => hl ⟨(abs_lt.mp h).1.le,(abs_lt.mp h).2.le⟩)
    simpa only [Real.norm_of_nonneg (norm_nonneg _),mul_one_div,
      Even.pow_abs (by decide : Even 12)] using pulse_tail g s u
  exact ⟨h,fun s => BoxFFT.Conjugation.physical_real (pulse_cont _ s) (pulse_hermitian _ s),
    fun s _ hx => symbol_series _ (pulse_cont _ s) (h s) hx⟩

def north (L n : ℕ) : Whole n := column n (coeffs (pulseFn (ratio L n))) 0
def nulls (L n : ℕ) : (Bool → ℝ) →ₗ[ℝ] Whole n where
  toFun u := u false • north L n + u true • flip n (north L n)
  map_add' _ _ := by simp only [Pi.add_apply,add_smul];abel
  map_smul' _ _ := by simp only [Pi.smul_apply,smul_add,smul_assoc,RingHom.id_apply]

theorem full_north (g : Counts.Grid L n i) (hk : k.natAbs ≤ L-1) :
    full L n k (north L n) = 0 := by
  have h := true_null (params g).2.2.1 _ (wanted g hk)
  rw [freq_eq] at h
  rw [north,(pulse_series g).read g.positive,pulse_eq _ _ (rep_mem n k),
    pulse_eq _ _ (rep_mem n k)]
  simp only [Bool.not_true,Bool.not_false,h,mul_zero,Complex.zero_re]

theorem full_nulls (g : Counts.Grid L n i) (hk : k.natAbs ≤ L-1) (u : Bool → ℝ) :
    full L n k (nulls L n u) = 0 := by
  change full L n k (u false • north L n + u true • flip n (north L n)) = _
  rw [map_add,map_smul,map_smul,full_flip g.positive,full_north g hk,mul_zero,smul_zero,smul_zero,add_zero]

end
end SphericalDesigns.Construction.Bridge
