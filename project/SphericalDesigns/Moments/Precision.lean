import SphericalDesigns.Moments.Components

/-! Conversion to scale 10¹²⁸ and comparison to the exact integrals. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure Bessel Transition
set_option maxHeartbeats 2200000
set_option exponentiation.threshold 1800
set_option maxRecDepth 24000

lemma rounding {x : ℤ} (h : |x| < 2^750) :
    |4*10^67*1001^2 * (multiplier * (x/2^560)) - x| ≤ 2^561 := by
  rw [abs_lt] at h
  rw [abs_le]
  norm_num [multiplier] at h ⊢
  constructor <;> omega

noncomputable section

def decode (q : ℤ) : ℝ := (q:ℝ)/10^128
def component (r : Fin 4) (l : Lines) (e : Bool) (i j : ℕ) :=
  output (point r) (source r) i (l i) e j

variable {i j : ℕ} {r : Fin 4} {f : ℕ → Lines}

lemma component_precision (r : Fin 4) (l : Lines) (e : Bool) (h : col i j ≤ 2160) :
    |decode (component r l e i j)-proposal r l e i j/B^2| ≤ 1/10^32 := by
  have v := rounding (rawTerm_bound (point_bound r) h (source r) (l i) e)
  change |4*10^67*1001^2 * component r l e i j - rawTerm (point r) (source r) i (l i) e j|
    ≤ 2^561 at v
  have w := (Int.cast_le (R:=ℝ)).mpr v
  push_cast at w
  rw [raw_real,abs_le] at w
  unfold decode
  rw [abs_le]
  have u : B = 1001/1000 := by norm_num [B,inflation]
  rw [u,div_pow,div_div_eq_mul_div]
  unfold R at w
  constructor <;> linarith only [w.1,w.2]

lemma Pieces.proposal_precision (p : Pieces r f) (e : Bool) (h : col i j ≤ 2160) :
    |proposal r (join f) e i j/B^2 - exactPart (τ r) e i (col i j)| ≤ 2/10^41 := by
  rw [exactPart,←sub_div,abs_div,abs_of_nonneg (sq_nonneg B)]
  have z : 1 ≤ B^2 := by norm_num [B,inflation]
  refine (div_le_self (abs_nonneg _) z).trans ?_
  cases e
  · exact p.model.deriv h
  · exact (p.model.one h).trans (by norm_num)

theorem Pieces.precision (p : Pieces r f) (e : Bool) (h : col i j ≤ 2160) :
    |decode (component r (join f) e i j)-exactPart (τ r) e i (col i j)| ≤ 2/10^32 :=
  (abs_sub_le ..).trans ((add_le_add (component_precision _ _ _ h)
    (p.proposal_precision e h)).trans (by norm_num))

lemma entry_parts (r : Fin 4) (m i k : ℕ) :
    entry m (τ r) i k =
      exactPart (τ r) true i k + exactPart (τ r) false i k / ((m:ℝ)+1)^2 := by
  simp only [Bessel.entry,exactPart,Bool.false_eq_true,if_false,if_true,div_div]

def fromComponents (r : Fin 4) (l : Lines) (m i j : ℕ) :=
  decode (component r l true i j)+decode (component r l false i j)/((m:ℝ)+1)^2

theorem Pieces.entry (p : Pieces r f) (m : ℕ) (h : col i j ≤ 2160) :
    |fromComponents r (join f) m i j - Bessel.entry m (τ r) i (col i j)| ≤ 4/10^32 := by
  rw [fromComponents,entry_parts,add_sub_add_comm,←sub_div]
  refine (abs_add_le ..).trans ?_
  rw [abs_div,abs_of_nonneg (sq_nonneg ((m:ℝ)+1))]
  exact (add_le_add (p.precision true h)
    ((div_le_self (abs_nonneg _) (one_le_pow₀ (le_add_of_nonneg_left (Nat.cast_nonneg _))))
      |>.trans (p.precision false h))).trans (by norm_num)

end
end SphericalDesigns.Construction.Moments
