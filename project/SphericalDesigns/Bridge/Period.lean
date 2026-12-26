import SphericalDesigns.Bridge.Cycle

/-! Translation and scaling of real columns with absolutely convergent
Fourier series. The series is periodized before any cutoff. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel Operator
open Complex (I)
noncomputable section
set_option maxHeartbeats 1800000

abbrev Pair := Bool → ℂ
abbrev Coeff := Bool → ℤ → ℂ

structure Series (c : Coeff) (f : ℝ → Pair) : Prop where
  absSum : ∀ b, Summable fun j => ‖c b j‖
  real : ∀ b j, (c b j).im = 0
  series : ∀ b, ∀ x ∈ Set.Icc (-(1/2):ℝ) (1/2),
    HasSum (fun j => c b j * phase j x) (f x b)

def column (n : ℕ) (c : Coeff) (j : ℤ) : Whole n :=
  fun b a => (sourcePeriod (c b) (2*n+1) ((a.val:ℤ)-j)).re

def convolve (n r : ℕ) (c : Coeff) : (Fin r → ℝ) →ₗ[ℝ] Whole n where
  toFun v := ∑ j : Fin r, v j • column n c (j.val:ℤ)
  map_add' _ _ := by simp only [Pi.add_apply,add_smul,sum_add_distrib]
  map_smul' _ _ := by simp only [Pi.smul_apply,smul_sum,smul_assoc,RingHom.id_apply]

variable {n L r : ℕ} {k : ℤ} {c : Coeff} {f : ℝ → Pair}

lemma convolve_eval (n r : ℕ) (c : Coeff) (v : Fin r → ℝ) (b : Bool) (a : Cycle n) :
    convolve n r c v b a = ∑ j : Fin r, (column n c j.val b a)*v j := by
  simp only [convolve,LinearMap.coe_mk,AddHom.coe_mk,sum_apply,Pi.smul_apply,smul_eq_mul]
  exact sum_congr rfl (fun j _ => mul_comm ..)

lemma Series.column_cast (h : Series c f) (b : Bool) (a : Cycle n) (j : ℤ) :
    (column n c j b a:ℂ) = sourcePeriod (c b) (2*n+1) ((a.val:ℤ)-j) := by
  have p : Summable (fun l : ℤ => if (2*n+1:ℤ) ∣ l-((a.val:ℤ)-j) then c b l else 0) := by
    apply Summable.of_norm_bounded (h.absSum b)
    intro l
    split <;> simp
  apply Complex.ext
  · rfl
  · rw [Complex.ofReal_im,sourcePeriod,Complex.im_tsum p]
    simp [apply_ite Complex.im,h.real]

lemma Series.translate (h : Series c f) (n : ℕ) (k j : ℤ) (b : Bool) :
    ∑ a : Cycle n, χ n k a * (column n c j b a:ℂ) =
      χ n k j * f (rep n k) b := by
  simp_rw [h.column_cast]
  refine translated_character _ _ (h.absSum b) (χ_add n k) j _ ?_
  simp_rw [χ_rep]
  exact h.series _ _ (rep_mem n k)

lemma full_eq (L n : ℕ) (k : ℤ) (v : Whole n) :
    full L n k v =
      (ψ L n (k/L) 0 * (I*((k/L:ℝ):ℂ)*linFrequency (1/2) (k/L)
        (∑ a, χ n k a * (v true a:ℂ)) (∑ a, χ n k a * (v false a:ℂ)))).re := by
  change (∑ a, read L n k a _ _).re = _
  apply congrArg Complex.re
  simp only [linFrequency,mul_sum,mul_add,←sum_add_distrib]
  apply sum_congr rfl
  intro a _
  unfold read evaluate linFrequency
  ring

lemma Series.read (h : Series c f) (lp : 0 < (L:ℝ)) (n : ℕ) (k j : ℤ) :
    full L n k (column n c j) =
      (wave (k/L * position L n j) * (I*((k/L:ℝ):ℂ)*linFrequency (1/2) (k/L)
        (f (rep n k) true) (f (rep n k) false))).re := by
  rw [full_eq,h.translate,h.translate,position_eq lp]
  apply congrArg Complex.re
  unfold linFrequency
  ring

theorem Series.convolve (h : Series c f) (lp : 0 < (L:ℝ)) (n : ℕ) (k : ℤ) (v : Fin r → ℝ) :
    full L n k (Bridge.convolve n r c v) =
      (∑ j : Fin r, ψ L n (k/L) j * (I*((k/L:ℝ):ℂ)*
        linFrequency (1/2) (k/L) (f (rep n k) true) (f (rep n k) false) * (v j:ℂ))).re := by
  change full L n k (∑ j : Fin r, v j • column n c j.val) = _
  rw [map_sum,Complex.re_sum]
  apply sum_congr rfl
  intro j _
  rw [map_smul,h.read lp,smul_eq_mul,←Complex.re_ofReal_mul]
  apply congrArg Complex.re
  simp only [position,Int.cast_natCast,ψ,center_eq]
  ring

end
end SphericalDesigns.Construction.Bridge

