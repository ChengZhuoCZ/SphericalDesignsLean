import SphericalDesigns.Dual.Norm

/-! Taylor expansion of B x G(x). All powers use normalized jets
and the same B as the band-limited expansion. -/
namespace SphericalDesigns.Construction.Dual
open Finset Arc Real Bessel Low Transition
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 24576

variable {F : Jets} {d : Fin 6} {e : Bool} {p k L n m : ℕ} {x δ M : ℝ}
    {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}

lemma product_chain (u : Chain F) : Chain (product F) := by
  intro p x
  have t := (((hasDerivAt_id' x).const_mul B).mul (u p x)).add
    ((u (p-1) x).const_mul (p:ℝ))
  convert t using 1
  cases p <;> simp only [product,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_zero,Nat.cast_one]
    <;> ring

lemma product_bound (hx : |x| ≤ 36) (hp : p ≤ 10) (h : |F p x| ≤ M)
    (u : |F (p-1) x| ≤ M) : |product F p x| ≤ 50*M := by
  have z := (abs_nonneg _).trans h
  have a : |B*x| ≤ 37 := by
    rw [abs_mul,abs_of_pos B_pos]
    norm_num [B,inflation]
    linarith only [hx]
  have w : |(p:ℝ)| ≤ 10 := by
    rw [abs_of_nonneg (by positivity)]
    exact_mod_cast hp
  rw [product]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul (p:ℝ)]
  exact (add_le_add (mul_le_mul a h (abs_nonneg _) (by norm_num))
    (mul_le_mul w u (abs_nonneg _) (by norm_num))).trans (by linarith only [z])

lemma dot_eval (d : Fin 6) (e : Bool) (p : ℕ) (a : ℕ → ℝ) :
    dot (indices d) a (eval d e p) =
      product (expansion (slot d) (degree 1) a) p (center d e) := by
  simp only [dot,indices,eval,product,expansion,mul_sum,←sum_add_distrib]
  exact sum_congr rfl fun _ _ => by ring

lemma jet_error (g : Counts.Grid L n row) (h : Spectrum (slot d) L n v s A)
    (e : Bool) (hp : p ≤ 9) :
    |product (full L n (slot d) A) p (center d e) - dot (indices d) (vector L n A) (eval d e p)| ≤
      1/10^49 * √(size L n A) := by
  obtain ⟨a,w⟩ := center_bounds d e
  have b0 : center d e ≤ (τ (g2 1):ℝ) := w.trans (by norm_num [τ,g2,Matrix.cons_val])
  let R := fun j x => full L n (slot d) A j x -
    expansion (slot d) (degree 1) (vector L n A) j x
  have q := product_bound (F:=R) (by rw [abs_of_nonneg a];linarith only [w] : |center d e| ≤ 36)
    (show p ≤ 10 by omega) (h.expand_error g 1 (by omega) a b0) (h.expand_error g 1 (by omega) a b0)
  rw [dot_eval]
  have t (f k : Jets) (x : ℝ) : product f p x - product k p x =
      product (fun j y => f j y - k j y) p x := by unfold product;ring
  rw [t]
  exact q.trans (by linarith only [sqrt_nonneg (size L n A)])

def approx (d : Fin 6) (e : Bool) (a : ℕ → ℝ) (δ : ℝ) :=
  ∑ p ∈ range 10, b p * δ^p * dot (indices d) a (eval d e p)

lemma weight_le (p : ℕ) (h : |δ| ≤ 7/100) : |b p * δ^p| ≤ 1 := by
  rw [abs_mul,abs_pow,abs_of_pos (b_pos _),b,div_mul_eq_mul_div,←mul_pow]
  have a : B*|δ| ≤ 1 := by norm_num [B,inflation];linarith only [h]
  exact (div_le_iff₀ (by positivity)).mpr ((pow_le_one₀ (mul_nonneg B_pos.le (abs_nonneg _)) a).trans
    (by rw [one_mul];exact_mod_cast Nat.factorial_pos p))

lemma approximation (g : Counts.Grid L n row) (h : Spectrum (slot d) L n v s A)
    (e : Bool) (hd : |δ| ≤ 7/100) :
    |terms (product (full L n (slot d) A)) 10 (center d e) δ -
      approx d e (vector L n A) δ| ≤ 1/10^48 * √(size L n A) := by
  rw [terms,approx,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum
    (g:=fun _ => 1/10^49*√(size L n A)) ?_).trans ?_)
  · intro p hp
    rw [←mul_sub,abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) (weight_le _ hd)).trans
      (jet_error g h e (by have := mem_range.mp hp;omega))
  · rw [sum_const,card_range,nsmul_eq_mul]
    push_cast;exact le_of_eq (by ring)

lemma product_taylor (g : Counts.Grid L n row) (A : ℕ → ℝ) (m : ℕ)
    (d : Fin 6) (e : Bool) (hd : |δ| ≤ 7/100) :
    |product (full L n m A) 0 (center d e+δ) -
      terms (product (full L n m A)) 10 (center d e) δ| ≤ 1/10^16*√(size L n A) := by
  refine (bound_rem (product_chain (full_chain L n m A)) 9 (center d e) hd
    (by positivity : 0 ≤ 50 * √(size L n A)) ?_).trans ?_
  · intro x hx
    have a : |x| ≤ 36 := by
      obtain ⟨t,w⟩ := center_bounds d e
      rw [abs_le] at hx ⊢
      constructor <;> linarith only [hx,t,w]
    exact product_bound a le_rfl (full_bound g ..) (full_bound g ..)
  · rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (by norm_num [b,B,inflation,Nat.factorial]) (sqrt_nonneg _)

theorem taylor (g : Counts.Grid L n row) (h : Spectrum (slot d) L n v s A)
    (e : Bool) (hd : |δ| ≤ 7/100) :
    |product (full L n (slot d) A) 0 (center d e+δ) -
      approx d e (vector L n A) δ| ≤ 1/10^15*√(size L n A) := by
  exact (abs_sub_le ..).trans ((add_le_add (product_taylor g A _ d e hd)
    (approximation g h e hd)).trans (by linarith only [sqrt_nonneg (size L n A)]))

end
end SphericalDesigns.Construction.Dual

