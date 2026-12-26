import SphericalDesigns.Forcing.Noise
import SphericalDesigns.Forcing.Table

/-! Test the inhomogeneous part of each local equation, including
the two independent pulses and the physical offset. -/
namespace SphericalDesigns.Construction.Forcing
open Finset Projector Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

def lm (p : ℕ) := low p * (1/16+(low p/4)^2/12-1/10^7)
def um (p : ℕ) := high p * (1/16+(high p/4)^2/12+1/10^7)
def baseLo (p : ℕ) (s : Bool) (j : ℕ) : ℚ :=
  if s ∧ 128 ≤ j then lm p*(1-(5941/1000*t (j-128)/1000)^2/2) else 0
def baseHi (p : ℕ) (s : Bool) (j : ℕ) : ℚ :=
  if s ∧ 128 ≤ j then um p else 0

def drift (T : Bank) (s : Bool) (j : ℕ) := raw (T none s).w j
def price (T : Bank) (W : Limits) (s : Bool) (j : ℕ) :=
  (raw (T none s).d j+860*raw (T (some .pulse) s).d j)*10^9 + getErr T W s j + 3*10^15
def covers (T : Bank) (W : Limits) (p : ℕ) (s : Bool) (j : ℕ) :=
  let m := readNum (W.body s).mid j
  let r := readNum (W.body s).rad j
  ((m-r)*10^11:ℤ) ≤ baseLo p s j*10^20 + (drift T s j*10^9-price T W s j:ℤ) ∧
  baseHi p s j*10^20 + (drift T s j*10^9+price T W s j:ℤ) ≤ ((m+r)*10^11:ℤ)
instance (T : Bank) (W : Limits) (p : ℕ) (s : Bool) (j : ℕ) : Decidable (covers T W p s j) :=
  by unfold covers;dsimp;infer_instance
def Covered (T : Bank) (W : Limits) (p : ℕ) := ∀ s : Bool, ∀ j : Fin 256, covers T W p s j.val
instance (T : Bank) (W : Limits) (p : ℕ) : Decidable (Covered T W p) := by
  unfold Covered;infer_instance

variable {L n p j : ℕ} {i : Fin 26} {T : Bank} {W : Limits} {s : Bool}

open Bridge Counts SphericalDesigns.Wind Real in
lemma moment_range (a : Pitch i p) (g : Grid L n i) (big : 1000 ≤ L) :
    0 ≤ (lm p:ℝ) ∧ (lm p:ℝ) ≤ firstMoment L n ∧ firstMoment L n ≤ (um p:ℝ) := by
  obtain ⟨l,q,r,b⟩ := a.band g
  have hl : 0 < (low p:ℝ) := by linarith
  have hm := g.mesh_product.1
  have u := quarter_range g
  have f := abs_le.mp (Deficit.x_close (by exact_mod_cast big : 1000 ≤ (L:ℝ))
    (by linarith only [u.1]) u.2)
  change _ ≤ firstMoment L n / _ - _ ∧ firstMoment L n / _ - _ ≤ _ at f
  rw [quarter_eq g.positive,show 4*(mesh L (2*n+1)/4)=mesh L (2*n+1) by ring] at f
  unfold lm um; push_cast
  let h := mesh L (2*n+1)
  have v : 0 ≤ 1/16+((low p:ℝ)/4)^2/12-1/10^7 := by nlinarith only [sq_nonneg ((low p:ℝ)/4)]
  refine ⟨mul_nonneg hl.le v,?_,?_⟩
  · calc
      _ ≤ (1/16+((low p:ℝ)/4)^2/12-1/10^7)*h := by rw [mul_comm];gcongr
      _ ≤ _ := (le_div_iff₀ hm).mp (by
        have w := pow_le_pow_left₀ hl.le q 2
        linarith only [f.1,w])
  · calc
      _ ≤ (1/16+(h/4)^2/12+1/10^7)*h := (div_le_iff₀ hm).mp (by unfold h;linarith only [f.2])
      _ ≤ _ := by rw [mul_comm]; unfold h; gcongr; linarith

open Bridge Counts SphericalDesigns.Wind SphericalDesigns.Mask.Tail Real in
def initial (L n : ℕ) (s : Bool) (j : ℕ) : ℝ :=
  if s ∧ 128 ≤ j then firstMoment L n * cos (centerAt L (2*n+1) (j-128)/L) else 0

open Bridge Counts SphericalDesigns.Wind SphericalDesigns.Mask.Tail Real in
lemma initial_range (hj : j < 256) (a : Pitch i p) (g : Grid L n i) (big : 1000 ≤ L) :
    (baseLo p s j:ℝ) ≤ initial L n s j ∧ initial L n s j ≤ (baseHi p s j:ℝ) := by
  rw [initial,baseLo,baseHi]
  split
  · obtain ⟨h,q,r⟩ := moment_range a g big
    have hp := g.mesh_product.1
    have hu := g.spacing.2
    have lp := g.positive
    have z : 1000 ≤ (L:ℝ) := by exact_mod_cast big
    let y := centerAt L (2*n+1) (j-128)/L
    have l : 0 ≤ y := by unfold y;rw [center_eq];positivity
    have u : y ≤ 5941/1000*(t (j-128):ℝ)/1000 := by
      unfold y t;rw [center_eq];push_cast;gcongr
    have c := (sub_le_sub_left (div_le_div_of_nonneg_right (pow_le_pow_left₀ l u 2)
      (by norm_num : 0 ≤ (2:ℝ))) 1).trans (one_sub_sq_div_two_le_cos (x:=y))
    push_cast
    constructor
    · exact (mul_le_mul_of_nonneg_left c h).trans (by
        by_cases u : 0 ≤ cos y
        · exact mul_le_mul_of_nonneg_right q u
        · have hh : j < 256 → cos y < 0 → False := by
            intro hj neg
            have d : ((j-128:ℕ):ℝ) ≤ 127 := by exact_mod_cast (show j-128 ≤ 127 by omega)
            have y1 : y ≤ 1 := by
              unfold y; rw [center_eq]
              apply le_trans (b:=(5941:ℝ)/1000*(127+3/4)/1000) _ (by norm_num)
              gcongr
            nlinarith only [neg,one_sub_sq_div_two_le_cos (x:=y),pow_le_pow_left₀ l y1 2]
          exact False.elim (hh hj (lt_of_not_ge u)))
    · exact (mul_le_of_le_one_right (h.trans q) (cos_le_one _)).trans r
  · norm_num

end
end SphericalDesigns.Construction.Forcing
