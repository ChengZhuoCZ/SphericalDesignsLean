import SphericalDesigns.Multipliers.Parameters
import SphericalDesigns.Multipliers.Word

namespace SphericalDesigns.Construction.Multipliers
open Real Finset BoxFFT SphereCert.Support Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536

structure Line where
  w : ℕ
  d : ℕ

def bias (l : Family) := allowance l+2*2^77
def big (p : Fin 4 → ℤ) := ∀ t, |p t| ≤ 2^75
instance (p : Fin 4 → ℤ) : Decidable (big p) := by unfold big;infer_instance
def feasible (F : Fin 4 → ZBox) (l : Family) (Y U : Four) (v : Line) :=
  big (mid ∘ F) ∧ big (dev ∘ F) ∧ (∀ r, upperCheck (U r) (Y r) = true) ∧
  validWord 0 (mid ∘ F) 56 Y v.w = true ∧
  validWord (bias l) (dev ∘ F) 57 U v.d = true
instance (F : Fin 4 → ZBox) (l : Family) (Y U : Four) (v : Line) :
    Decidable (feasible F l Y U v) := by unfold feasible;infer_instance

def sumReal (w : Fin 4 → ℝ) (Y : Four) (j : ℕ) := ∑ r, w r * scalar (Y r) j
def Line.center (v : Line) (j : ℕ) := (raw v.w j:ℝ)/10^11
def Line.rad (v : Line) (j : ℕ) := (raw v.d j:ℝ)/10^11

variable {l : Family} {F : Fin 4 → ZBox} {v : Line} {w : Fin 4 → ℝ} {Y U : Four} {j : ℕ}

lemma variation (a : ∀ r, (F r).Holds B (w r))
    (p : ∀ r, upperCheck (U r) (Y r) = true) (h : j < 257) :
    |10^34*sumReal w Y j-(dot (mid ∘ F) 56 Y j:ℤ)| ≤ (dot (dev ∘ F) 57 U j:ℝ) := by
  simp only [sumReal,dot,Int.cast_sum,mul_sum,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans (sum_le_sum ?_)
  intro r _
  have u := center_bound (a r)
  have b : |(raw (Y r) j:ℝ)| ≤ upper (U r) j := by exact_mod_cast upper_valid (p r) h
  have e := mul_le_mul u b (abs_nonneg _) ((abs_nonneg _).trans u)
  rw [← abs_mul] at e
  simp only [Function.comp_apply,Int.cast_mul]
  convert e using 2
  unfold scalar raw;ring

theorem inclusion (a : ∀ r, (F r).Holds B (w r)) (p : feasible F l Y U v) (h : j < 257)
    {x : ℝ} (u : |x-sumReal w Y j| ≤ (allowance l:ℝ)/10^34) :
    |x-v.center j| ≤ v.rad j := by
  obtain ⟨b,c,d,e,f⟩ := p
  have z := variation a d h
  have t := word_valid (by norm_num : |(0:ℤ)| ≤ 2^110) b (by decide) e h
  have w0 : |(10:ℝ)^23*raw v.w j - (dot (mid ∘ F) 56 Y j:ℝ) - 0| ≤ 2^77 := by exact_mod_cast t
  have lim : |bias l| ≤ 2^110 := by cases l <;> norm_num [bias,allowance]
  have k := word_valid lim c (by decide) f h
  have v0 : |(10:ℝ)^23*raw v.d j-(dot (dev ∘ F) 57 U j:ℝ)-(bias l:ℝ)| ≤ 2^77 := by
    exact_mod_cast k
  rw [abs_le,bias] at v0
  push_cast at v0
  rw [abs_le] at w0 z u
  rw [Line.rad,Line.center,abs_le]
  constructor <;> linarith only [v0.1,w0.1,w0.2,z.1,z.2,u.1,u.2]

end
end SphericalDesigns.Construction.Multipliers
