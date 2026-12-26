import SphericalDesigns.Arc.Rounding

/-! Rescale the two normalized offsets, allowing asymmetric splitting
at level 40. All tests here are over the rationals. -/
namespace SphericalDesigns.Construction.Arc
open Real Low

def adj (d : ℕ) := if d = 40 then (2/1000:ℚ) else 0
def stretch (d : ℕ) := if d = 40 then (1000004/1000000:ℚ) else 1

def tQ (d : ℕ) := ((limits d).center:ℚ)/10^6
def zQ (d : ℕ) := ((limits d).radius:ℚ)/10^12
def lQ (d : ℕ) := ((limits d).left:ℚ)/10^12
def uQ (d : ℕ) := ((limits d).right:ℚ)/10^12
def zMin (d : ℕ) := ((limits d).zl:ℚ)/10^12
def zMax (d : ℕ) := ((limits d).zu:ℚ)/10^12
def sMin (d : ℕ) := ((limits d).sl:ℚ)/10^12
def sMax (d : ℕ) := ((limits d).su:ℚ)/10^12

def okScale (d : ℕ) :=
  let a := zMin d
  let b := zMax d + adj d*sMax d
  tQ d - zQ d ≤ cQ d + min (999/1000*a) (1001/1000*a) ∧
  cQ d + max (999/1000*b) (1001/1000*b) ≤ tQ d + zQ d ∧
  lQ d ≤ 999/1000*sMin d ∧ 1001/1000*(stretch d*sMax d) ≤ uQ d ∧
  (d ≠ 0 → 0 < lQ d) ∧ zQ d + uQ d ≤ 9/10 ∧
  0 < tQ d ∧ tQ d ≤ 1830 ∧ (d < 244 → tQ d ≤ 1560)

instance (d : ℕ) : Decidable (okScale d) := by unfold okScale;infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 65536 in
theorem scales : ∀ d : Fin 304, okScale d.val := by decide +kernel

noncomputable section
set_option maxRecDepth 8192
set_option maxHeartbeats 1200000

def box (d : ℕ) : Box := ⟨tQ d,zQ d,lQ d,uQ d⟩
structure Normalized (d : ℕ) (z s : ℝ) : Prop where
  zl : (zMin d:ℝ) ≤ z
  zu : z ≤ (zMax d:ℝ)
  sl : (sMin d:ℝ) ≤ s
  su : s ≤ (sMax d:ℝ)

structure Shifted (d : ℕ) (z w s u : ℝ) : Prop where
  low : z ≤ w
  high : w ≤ z + (adj d:ℝ)*s
  small : s ≤ u
  large : u ≤ (stretch d:ℝ)*s

variable {L n d : ℕ} {i : Fin 26} {z w s u : ℝ}

lemma inv_beta (g : Counts.Grid L n i) :
    999/1000 ≤ (β L n)⁻¹ ∧ (β L n)⁻¹ ≤ 1001/1000 := by
  obtain ⟨a,b,c⟩ := beta g
  norm_num [Transition.inflation] at b c
  rw [←one_div,le_div_iff₀ a,div_le_iff₀ a]
  constructor <;> linarith only [b,c]

lemma scale_range {a b t : ℝ} (l : a ≤ w) (r : w ≤ b)
    (ta : 999/1000 ≤ t) (tb : t ≤ 1001/1000) :
    min (999/1000*a) (1001/1000*a) ≤ t*w ∧ t*w ≤ max (999/1000*b) (1001/1000*b) := by
  have tp : 0 ≤ t := by linarith only [ta]
  constructor
  · refine le_trans ?_ (mul_le_mul_of_nonneg_left l tp)
    rcases le_total 0 a with h|h
    · exact min_le_of_left_le (mul_le_mul_of_nonneg_right ta h)
    · exact min_le_of_right_le (mul_le_mul_of_nonpos_right tb h)
  · refine (mul_le_mul_of_nonneg_left r tp).trans ?_
    rcases le_total 0 b with h|h
    · exact le_max_of_le_right (mul_le_mul_of_nonneg_right tb h)
    · exact le_max_of_le_left (mul_le_mul_of_nonpos_right ta h)

lemma Shifted.regular (d : ℕ) (z : ℝ) (sp : 0 ≤ s) : Shifted d z z s s := by
  have a : (0:ℝ) ≤ (adj d:ℝ) := by unfold adj;split <;> norm_num
  have b : (1:ℝ) ≤ (stretch d:ℝ) := by unfold stretch;split <;> norm_num
  exact ⟨le_rfl,le_add_of_nonneg_right (mul_nonneg a sp),le_rfl,le_mul_of_one_le_left sp b⟩

lemma Normalized.inside (v : Normalized d z s) (w0 : Shifted d z w s u)
    (g : Counts.Grid L n i) (h : d < 304) :
    Inside (box d) (c0 d + (β L n)⁻¹*w - (box d).t) ((β L n)⁻¹*u) := by
  obtain ⟨a,b,c,f,_⟩ := scales ⟨d,h⟩
  have A := (Rat.cast_le (K:=ℝ)).mpr a
  have B := (Rat.cast_le (K:=ℝ)).mpr b
  have C := (Rat.cast_le (K:=ℝ)).mpr c
  have F := (Rat.cast_le (K:=ℝ)).mpr f
  push_cast at A B C F
  rw [cQ_cast] at A B
  have ap : (0:ℝ) ≤ (adj d:ℝ) := by unfold adj;split <;> norm_num
  have bp : (0:ℝ) ≤ (stretch d:ℝ) := by unfold stretch;split <;> norm_num
  have sl : (0:ℝ) ≤ (sMin d:ℝ) := by unfold sMin;push_cast;positivity
  obtain ⟨l,r⟩ := inv_beta g
  obtain ⟨p,q⟩ := scale_range (v.zl.trans w0.low)
    (w0.high.trans (add_le_add v.zu (mul_le_mul_of_nonneg_left v.su ap))) l r
  have sp := sl.trans v.sl
  have su := w0.large.trans (mul_le_mul_of_nonneg_left v.su bp)
  constructor
  · simp only [box,abs_le]
    constructor <;> linarith only [A,B,p,q]
  · simp only [box,lQ];push_cast;positivity
  · exact C.trans (mul_le_mul l (v.sl.trans w0.small) sl (by linarith only [l]))
  · exact (mul_le_mul r su (sp.trans w0.small) (by norm_num)).trans F

end
end SphericalDesigns.Construction.Arc

