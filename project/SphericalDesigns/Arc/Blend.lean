import SphericalDesigns.Arc.Residual

/-! One pair of order checks can certify intermediate orders having
the given parity. Rows, radii and both arc coefficients must be fixed. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel Transition
noncomputable section
set_option maxHeartbeats 1400000

def invOrder (m : ℕ) := ((m:ℝ)+1)⁻¹
def factor (m : ℕ) (e : Bool) := if e then (1:ℝ) else invOrder m
def mix (z x y : ℝ) := (1-z)*x + z*y

lemma ord_mono {m n : ℕ} (h : m ≤ n) : invOrder n ^ 2 ≤ invOrder m ^ 2 := by
  unfold invOrder
  exact pow_le_pow_left₀ (by positivity)
    (by gcongr) _

lemma middle {L M U : ℝ} (l : L ≤ M) (u : M ≤ U) :
    ∃ z ∈ Set.Icc (0:ℝ) 1, M = mix z U L := by
  rcases eq_or_lt_of_le (l.trans u) with e|e
  · exact ⟨0,⟨le_rfl,zero_le_one⟩,by simp [mix,le_antisymm u (e ▸ l : U ≤ M)]⟩
  have p : 0 < U-L := sub_pos.mpr e
  refine ⟨(U-M)/(U-L),⟨div_nonneg (sub_nonneg.mpr u) p.le,
    (div_le_iff₀ p).mpr (by linarith)⟩,?_⟩
  unfold mix
  field_simp
  ring

lemma column_scale (R : Row) (m p j : ℕ) :
    R.column m p j = factor m R.east * R.column 0 p j := by
  unfold Row.column basis factor
  split
  · rw [one_mul]
  · simp only [vertical,invOrder,Nat.cast_zero,zero_add,div_one]
    ring

lemma main_scale (R : Row) (m j : ℕ) :
    R.main m j = factor m R.east * R.main 0 j := by
  rw [Row.main,Row.main,combination,combination,mul_sum]
  exact sum_congr rfl fun p _ => by rw [column_scale R m];ring

lemma matrix_scale (R : Row) (m i j : ℕ) :
    R.matrix m i j = factor m R.east ^ 2 * R.matrix 0 i j := by
  rw [Row.matrix,Row.matrix,mul_sub,mul_sum,outer,outer,main_scale R m,main_scale R m]
  congr 1
  · ring
  · exact sum_congr rfl fun p _ => by
      rw [outer,outer,column_scale R m,column_scale R m];ring

variable {l m u : ℕ} {z : ℝ}

def Blend (l m u : ℕ) (z : ℝ) := invOrder m ^ 2 = mix z (invOrder l ^ 2) (invOrder u ^ 2)

lemma Blend.row (h : Blend l m u z) (R : Row) (i j : ℕ) :
    R.matrix m i j = mix z (R.matrix l i j) (R.matrix u i j) := by
  rw [matrix_scale R m,matrix_scale R l,matrix_scale R u]
  unfold factor
  split
  · unfold mix;ring
  · rw [show invOrder m ^ 2 = _ from h]
    unfold mix;ring

lemma entry_eq (m : ℕ) (T : ℝ) (i j : ℕ) :
    entry m T i j = I 1 i j (B*T)/B^2 + invOrder m ^ 2 * (U i j (B*T)/B^2) := by
  rw [entry,invOrder,←div_div,inv_pow]
  ring

lemma Blend.entry (h : Blend l m u z) (T : ℝ) (i j : ℕ) :
    Bessel.entry m T i j = mix z (Bessel.entry l T i j) (Bessel.entry u T i j) := by
  rw [entry_eq,entry_eq,entry_eq,show invOrder m ^ 2 = _ from h]
  unfold mix;ring

lemma Blend.target (h : Blend l m u z) (r : Fin 4) (i j : ℕ) :
    targetMatrix r m i j = mix z (targetMatrix r l i j) (targetMatrix r u i j) := by
  simp only [targetMatrix,h.entry]
  unfold mix;ring

lemma Blend.aggregate {ι : Type} (h : Blend l m u z) (s : Finset ι) (R : ι → Row)
    (r : Fin 4) (i j : ℕ) :
    Arc.aggregate s R r m i j = mix z (Arc.aggregate s R r l i j) (Arc.aggregate s R r u i j) := by
  simp only [Arc.aggregate,h.row,h.target,mix,sum_add_distrib,←mul_sum]
  ring

lemma Blend.form {ι : Type} (h : Blend l m u z) (s : Finset ι) (R : ι → Row)
    (r : Fin 4) (S : Finset ℕ) (a : ℕ → ℝ) :
    Bessel.form S a (Arc.aggregate s R r m) =
      mix z (Bessel.form S a (Arc.aggregate s R r l)) (Bessel.form S a (Arc.aggregate s R r u)) := by
  have e : Arc.aggregate s R r m = fun i j =>
    (1-z)*Arc.aggregate s R r l i j + z*Arc.aggregate s R r u i j := by
    ext i j
    exact h.aggregate ..
  rw [e,plus,linear,linear]
  rfl

theorem interpolate {ι : Type} (s : Finset ι) (R : ι → Row) (r : Fin 4) (S : Finset ℕ)
    (lm : l ≤ m) (mu : m ≤ u)
    (hl : Adequate S r (aggregate s R r l) (fun _ => 0))
    (hu : Adequate S r (aggregate s R r u) (fun _ => 0)) :
    Adequate S r (aggregate s R r m) (fun _ => 0) := by
  obtain ⟨z,hz,h⟩ := middle (ord_mono mu) (ord_mono lm)
  intro a
  rw [Blend.form h]
  unfold mix
  linarith only [mul_le_mul_of_nonneg_left (hl a) (sub_nonneg.mpr hz.2),
    mul_le_mul_of_nonneg_left (hu a) hz.1]

end
end SphericalDesigns.Construction.Arc
