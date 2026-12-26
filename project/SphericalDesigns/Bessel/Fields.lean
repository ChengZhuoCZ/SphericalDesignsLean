import SphericalDesigns.Bessel.Kernel

/-! Untruncated normalized derivative fields, for the east component G
and for V=(xG)'/(m+1). The local orientation is included in V. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier Transition Low
noncomputable section
set_option maxHeartbeats 1200000

abbrev Jets := ℕ → ℝ → ℝ

def vertical (m : ℕ) (F : Jets) (p : ℕ) (x : ℝ) :=
  (((p:ℝ)+1)*F p x + B*x*F (p+1) x) / ((m:ℝ)+1)
def full (L n m : ℕ) (A : ℕ → ℝ) (p : ℕ) (x : ℝ) :=
  signProd m p * jet (gap L n) L A m p x
def field (L n m : ℕ) (A : ℕ → ℝ) (east : Bool) : Jets :=
  if east then full L n m A else vertical m (full L n m A)
def approximant (m N : ℕ) (a : ℕ → ℝ) (east : Bool) : Jets :=
  if east then expansion m N a else vertical m (expansion m N a)
def basis (m : ℕ) (east : Bool) (j : ℕ) : Jets := if east then K j else vertical m (K j)

def Chain (F : Jets) : Prop := ∀ p x, HasDerivAt (F p) (B * F (p+1) x) x

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}
    {F : Jets}

lemma full_chain (L n m : ℕ) (A : ℕ → ℝ) : Chain (full L n m A) := by
  intro p x
  convert (jet_diff (gap L n) L A m p x).const_mul (signProd m p) using 1
  rw [full,prod_next]
  ring

lemma Chain.vertical (u : Chain F) (m : ℕ) : Chain (vertical m F) := by
  intro p x
  have t := (((u p x).const_mul ((p:ℝ)+1)).add
    (((hasDerivAt_id' x).const_mul B).mul (u (p+1) x))).div_const ((m:ℝ)+1)
  convert t using 1
  simp only [Bessel.vertical,Nat.cast_add,Nat.cast_one]
  ring

theorem field_chain (L n m : ℕ) (A : ℕ → ℝ) (e : Bool) : Chain (field L n m A e) := by
  unfold field
  split
  · exact full_chain L n m A
  · exact (full_chain L n m A).vertical _

lemma approx_chain (m N : ℕ) (a : ℕ → ℝ) (e : Bool) : Chain (approximant m N a e) := by
  have h : Chain (expansion m N a) := expansion_diff m N a
  unfold approximant
  split
  · exact h
  · exact h.vertical _

lemma Chain.iterated (u : Chain F) (p : ℕ) : iteratedDeriv p (F 0) = fun x => B^p * F p x := by
  induction p with
  | zero => ext x;simp
  | succ p ih =>
    rw [iteratedDeriv_succ,ih]
    funext x
    rw [((u p x).const_mul (B^p)).deriv,pow_succ,mul_assoc]

theorem Spectrum.full_eq (h : Spectrum m L n v s A) : full L n m A 0 = G m L n v s := by
  ext x
  rw [full,prod_zero,one_mul,jet,←base_eq]
  exact h.wave x

theorem Spectrum.vertical_eq (h : Spectrum m L n v s A) (g : Counts.Grid L n row) :
    vertical m (full L n m A) 0 = V m L n v s := by
  ext x
  have t := (hasDerivAt_id' x).mul (full_chain L n m A 0 x)
  rw [h.full_eq] at t
  have u := t.unique (xG_diff g m v s x)
  simp only [Nat.cast_add,Nat.cast_one] at u
  rw [vertical,h.full_eq,div_eq_iff (by positivity)]
  push_cast
  linarith only [u]

theorem Spectrum.field_eq (h : Spectrum m L n v s A) (g : Counts.Grid L n row) (e : Bool) :
    field L n m A e 0 = if e then G m L n v s else V m L n v s := by
  cases e
  · exact h.vertical_eq g
  · exact h.full_eq

lemma expand (m N : ℕ) (a : ℕ → ℝ) (e : Bool) (p : ℕ) (x : ℝ) :
    approximant m N a e p x = ∑ j ∈ active m N, a j * basis m e j p x := by
  cases e
  · simp only [approximant,basis,Bool.false_eq_true,if_false,vertical,expansion,mul_sum,
      ←sum_add_distrib,sum_div]
    exact sum_congr rfl fun _ _ => by ring
  · rfl

theorem Spectrum.expand_error (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (i : Fin 4) {p : ℕ} (hp : p ≤ 15) {x : ℝ} (lo : 0 ≤ x) (hi : x ≤ (τ (g2 i):ℝ)) :
    |full L n m A p x - expansion m (degree i) (vector L n A) p x| ≤
      1/10^51 * √(size L n A) := by
  rw [full,jet,← h.projection g,← mul_sub,← moment_sub (test_cont ..) (cut_cont ..),
    abs_mul,signProd_norm,one_mul]
  exact truncation g _ _ _ hp lo hi

end
end SphericalDesigns.Construction.Bessel
