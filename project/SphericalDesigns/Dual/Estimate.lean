import SphericalDesigns.Dual.Price

/-! Combine the checked Taylor coefficients and Taylor remainder
before passing from nominal to physical sites. -/
namespace SphericalDesigns.Construction.Dual
open Arc Bessel Finset Transition Real Low
noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 24576

def changeAt (d : Fin 6) (e : Bool) (a : ℕ → ℝ) (δ : ℝ) :=
  ∑ p ∈ range 9, b (p+1) * δ^(p+1) * dot (indices d) a (eval d e (p+1))

def pair (d : Fin 6) (x y : ℝ) := x - if d.val = 0 then 0 else y

def Solution (D : Triangle.Columns) (d : Fin 6) :=
  ∃ (r : ℕ) (c : Costs), Proof D d c ∧ covers d r ∧ cost d r c

variable {d : Fin 6} {e : Bool} {D : Triangle.Columns} {c : Costs} {x y w δ : ℝ}
    {row : Fin 26} {k L n : ℕ} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}

lemma split (d : Fin 6) (e : Bool) (a : ℕ → ℝ) (δ : ℝ) :
    approx d e a δ = dot (indices d) a (eval d e 0) + changeAt d e a δ := by
  rw [approx,sum_range_succ',add_comm]
  simp only [changeAt,b,Nat.factorial_zero,pow_zero,Nat.cast_one,div_one,one_mul]

lemma constant (d : Fin 6) (a : ℕ → ℝ) :
    dot (indices d) a (target d false 0) =
      pair d (dot (indices d) a (eval d false 0)) (dot (indices d) a (eval d true 0)) := by
  by_cases q : d.val = 0 <;> simp [dot,target,pair,q,mul_sub,sum_sub_distrib]

theorem Proof.change_bound (z : Proof D d c) (a : ℕ → ℝ) (e : Bool) (u : |δ| ≤ w) :
    |changeAt d e a δ| ≤ side w c e * √(saved D d a) := by
  unfold changeAt side
  rw [sum_mul]
  refine (abs_sum_le_sum_abs ..).trans (sum_le_sum ?_)
  intro p hp
  have l : p+1 ≤ 9 := mem_range.mp hp
  have q := z.bound a e l
  simp only [target,Nat.succ_ne_zero,if_false] at q
  rw [abs_mul,abs_mul,abs_pow,abs_of_pos (b_pos _),mul_assoc _ (charge ..)]
  exact mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) u _) (b_pos _).le)
    q (abs_nonneg _) (mul_nonneg (b_pos _).le (pow_nonneg ((abs_nonneg _).trans u) _))

theorem Proof.pair_bound (z : Proof D d c) (a : ℕ → ℝ) (u : |x| ≤ w) (v : |y| ≤ w) :
    |pair d (approx d false a x) (approx d true a y)| ≤ price d w c * √(saved D d a) := by
  have q := z.bound a false (by decide : 0 ≤ 9)
  rw [constant] at q
  have qx := z.change_bound a false u
  have qy := z.change_bound a true v
  rw [split,split]
  by_cases l : d.val = 0
  · simp only [pair,price,if_pos l,sub_zero,add_zero,add_mul] at q ⊢
    exact (abs_add_le ..).trans (add_le_add q qx)
  · simp only [pair,price,if_neg l,add_mul] at q ⊢
    rw [add_sub_add_comm,←add_sub_assoc]
    exact (abs_sub ..).trans (add_le_add ((abs_add_le ..).trans (add_le_add q qx)) qy)

lemma pair_error (d : Fin 6) {a b c e u : ℝ} (nn : 0 ≤ u) (t : |a-c| ≤ u) (z : |b-e| ≤ u) :
    |pair d a b - pair d c e| ≤ 2*u := by
  by_cases l : d.val = 0
  · simp only [pair,if_pos l,sub_zero]
    exact t.trans (by linarith only [nn])
  · simp only [pair,if_neg l]
    rw [sub_sub_sub_comm,two_mul]
    exact (abs_sub ..).trans (add_le_add t z)

def probe (d : Fin 6) (F : Jets) (x y : ℝ) :=
  pair d (product F 0 x) (product F 0 y)

def quota (D : Triangle.Columns) (d : Fin 6) (L n : ℕ) (A : ℕ → ℝ) :=
  (dualLimits d:ℝ) * √(saved D d (vector L n A)) + 4/10^15*√(size L n A)

theorem Proof.at_sites (z : Proof D d c) {r : ℕ} (cv : covers d r) (ct : cost d r c)
    (g : Counts.Grid L n row) (h : Spectrum (slot d) L n v s A) (u : near d r x y) :
    2 * |probe d (full L n (slot d) A) x y| ≤ quota D d L n A := by
  obtain ⟨a,b⟩ := u
  have q := pair_error d (by positivity) (taylor g h false (a.trans cv.hi))
    (taylor g h true (b.trans cv.hi))
  rw [add_sub_cancel,add_sub_cancel] at q
  have p := z.pair_bound (vector L n A) a b
  have tr (x y : ℝ) : |x| ≤ |x-y|+|y| := by
    simpa only [sub_add_cancel] using abs_add_le (x-y) y
  have l := (tr ..).trans (add_le_add q p)
  unfold probe quota
  linarith only [l,mul_le_mul_of_nonneg_right ct.le (sqrt_nonneg (saved D d (vector L n A)))]

theorem Solution.estimate (z : Solution D d)
    (g : Counts.Grid L n row) (h : Spectrum (slot d) L n v s A) (u : Fits (box d) x y) :
    2 * |probe d (full L n (slot d) A) x y| ≤ quota D d L n A := by
  obtain ⟨r,c,z,cv,ct⟩ := z
  rcases cv.nearby u with q|⟨q,l⟩
  · exact z.at_sites cv ct g h q
  · have t := z.at_sites cv ct g h q
    simp only [probe,pair,if_neg l] at t ⊢
    rwa [abs_sub_comm]

end
end SphericalDesigns.Construction.Dual

