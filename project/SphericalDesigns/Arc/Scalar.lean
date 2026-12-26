import SphericalDesigns.Arc.Weights

/-! A uniform scalar lower bound for all populations, displacements and
orders in the chosen ranges. The extreme ends of both intervals change
when the coefficient is negative. -/
namespace SphericalDesigns.Construction.Arc
open Real Low
set_option maxHeartbeats 1400000
set_option maxRecDepth 8192

def spanQ (x : ℚ) (i : Bool) := if i then x else 1
def cheap (d : ℕ) (e i : Bool) := minCount d e * spanQ (lQ d) i ^ 2
def dear (d : ℕ) (e i : Bool) := maxCount d e * spanQ (uQ d) i ^ 2
def scalar (r : Fin 4) (a h d : ℕ) (e i : Bool) : ℚ :=
  let c := coeff r a h d e i
  c * (if 0 ≤ c then cheap d e i else dear d e i)

noncomputable section
variable {a h d q m L n : ℕ} {e i : Bool} {x y : ℝ} {r : Fin 4}

lemma span_cast (v : ℚ) (i : Bool) : (spanQ v i:ℝ) = scale v i := by
  cases i <;> simp [spanQ,scale]

lemma minCount_le {d : ℕ} (h : d < 304) (e : Bool) :
    0 ≤ (minCount d e:ℝ) ∧ (minCount d e:ℝ) ≤ roof d ∧
    0 ≤ (maxCount d e:ℝ) ∧ (maxCount d e:ℝ) ≤ roof d := by
  obtain ⟨a,b,c,u⟩ := sizes ⟨d,h⟩ e
  exact ⟨by exact_mod_cast a,by exact_mod_cast b,by exact_mod_cast c,by exact_mod_cast u⟩

lemma price_range (hd : d < 304) (h : CountRange L n d q e) (f : Fits (box d) x y) (i : Bool) :
    let t := (quantity d q:ℝ)*common L n d e^2*scale (spacing x y) i^2
    (cheap d e i:ℝ) ≤ t ∧ t ≤ (dear d e i:ℝ) := by
  obtain ⟨l,b,u⟩ := f.bounds i
  obtain ⟨p,_,w,_⟩ := minCount_le hd e
  unfold cheap dear
  push_cast
  rw [span_cast,span_cast]
  exact ⟨mul_le_mul h.1 (pow_le_pow_left₀ l b 2) (sq_nonneg _) (p.trans h.1),
    mul_le_mul h.2 (pow_le_pow_left₀ (l.trans b) u 2) (sq_nonneg _) w⟩

theorem scalar_le (hd : d < 304) (mp : 0 < m) (mu : m ≤ 310) (l : a ≤ m) (u : m ≤ h)
    (low : qLo d ≤ q) (up : q ≤ qHi d) (size : CountRange L n d q e)
    (f : Fits (box d) x y) (r : Fin 4) (i : Bool) :
    (scalar r a h d e i:ℝ) ≤
      quantity d q * unitPrice r d q m e i * common L n d e^2 * scale (spacing x y) i ^2 := by
  obtain ⟨p,v⟩ := price_range hd size f i
  have b := coeff_le (r:=r) (e:=e) (i:=i) (q_positive hd) mp mu l u low up
  rw [mul_comm (quantity d q:ℝ),mul_assoc,mul_assoc,←mul_assoc (quantity d q:ℝ)]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right b (by positivity))
  unfold scalar
  dsimp only
  split
  · next hp =>
    rw [Rat.cast_mul]
    exact mul_le_mul_of_nonneg_left p (by exact_mod_cast hp)
  · next hp =>
    rw [Rat.cast_mul]
    exact mul_le_mul_of_nonpos_left v (by exact_mod_cast (le_of_not_ge hp))

lemma scalar_abs (hd : d < 304) (r : Fin 4) (a h : ℕ) (e i : Bool) :
    |(scalar r a h d e i:ℝ)| ≤ sizeBound d := by
  have l : (0:ℝ) ≤ zQ d := by unfold zQ;push_cast;exact div_nonneg (Nat.cast_nonneg _) (by norm_num)
  have x : (0:ℝ) ≤ lQ d := by unfold lQ;push_cast;exact div_nonneg (Nat.cast_nonneg _) (by norm_num)
  have y : (0:ℝ) ≤ uQ d := by unfold uQ;push_cast;exact div_nonneg (Nat.cast_nonneg _) (by norm_num)
  obtain ⟨_,_,_,f,_,t,_⟩ := scales ⟨d,hd⟩
  have z := (Rat.cast_le (K:=ℝ)).mpr t
  push_cast at z
  have U : (uQ d:ℝ) ≤ 1 := by linarith only [z,l]
  have L : (lQ d:ℝ) ≤ 1 := by
    have e0 : ∀ d : Fin 304, lQ d.val ≤ 1 := by
      decide +kernel
    exact_mod_cast e0 ⟨d,hd⟩
  obtain ⟨p,q,g,w⟩ := minCount_le hd e
  have bound {n c : ℝ} (np : 0 ≤ n) (nq : n ≤ roof d) (cp : 0 ≤ c) (cl : c ≤ 1) :
      |n*scale c i ^2| ≤ roof d := by
    rw [abs_of_nonneg (mul_nonneg np (sq_nonneg _))]
    have ss : scale c i ^ 2 ≤ 1 := by
      cases i
      · simp [scale]
      · exact pow_le_one₀ cp cl
    exact (mul_le_of_le_one_right np ss).trans nq
  unfold scalar sizeBound
  dsimp only
  rw [Rat.cast_mul,Rat.cast_mul,abs_mul]
  refine mul_le_mul (coeff_abs ..) ?_ (abs_nonneg _) (Nat.cast_nonneg _)
  split
  · rw [cheap,Rat.cast_mul,Rat.cast_pow,span_cast];exact bound p q x L
  · rw [dear,Rat.cast_mul,Rat.cast_pow,span_cast];exact bound g w y U

end
end SphericalDesigns.Construction.Arc

