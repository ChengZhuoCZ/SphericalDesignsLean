import SphericalDesigns.Dense.MomentSpace

/-! A spectral gap without numerical spectral information. Orthogonal
projection to W(k+1) preserves the shifted form on W(k). Descending
induction thus proves the lower bound k(k+1) on W(k). -/
namespace SphericalDesigns.Dense.Difference
open Finset
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 8192

variable {N k s m : ℕ} {x P : Vec}

lemma square_nonneg (d : ℕ) (x : Vec) : 0 ≤ dot d x x :=
  sum_nonneg (fun _ _ => mul_self_nonneg _)

lemma eig_gap (s : ℕ) : eig s + 1 ≤ eig (s+1) := by
  unfold eig;push_cast;linarith only [Nat.cast_nonneg (α:=ℝ) s]

lemma Vanish.gap (h : Vanish N k x) (p : k ≤ N+1) : 0 ≤ dot (N+1) x (shift N k x) := by
  induction p using Nat.decreasingInduction generalizing x with
  | self =>
    rw [dot,sum_eq_zero (fun i hi => by rw [h.all i (mem_range.mp hi),zero_mul])]
  | of_succ k _ ih =>
    obtain ⟨y,v,t⟩ := project N (k+1) x
    have w := v.mono (Nat.le_succ k)
    have a : dot (N+1) x (shift N k x) = dot (N+1) y (shift N k y) := by
      rw [dot_comm x, t _ h.advance, dot_comm,shift_symm,dot_comm x,
        t _ w.advance, dot_comm]
    rw [a,shift_dot]
    have g := ih v
    rw [shift_dot] at g
    linarith only [g,mul_le_mul_of_nonneg_right
      ((le_add_of_nonneg_right (by norm_num : (0:ℝ) ≤ 1)).trans (eig_gap k))
      (square_nonneg (N+1) y)]

lemma size_le (h : N+1 ≤ 1024) (x : Vec) :
    size (N+1) x ^ 2 ≤ 1024 * dot (N+1) x x := by
  have a := sq_sum_le_card_mul_sum_sq (s:=range (N+1)) (f:=fun i => |x i|)
  simp only [sq_abs,card_range] at a
  unfold dot
  simp only [←sq]
  exact a.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast h) (by positivity))

lemma bound_abs (x : Vec) {d j : ℕ} (h : j < d) : |x j| ≤ size d x :=
  single_le_sum (f:=fun j => |x j|) (fun _ _ => abs_nonneg _) (mem_range.mpr h)

theorem approximate (w : N+1 ≤ 1024) (a : s ≤ N)
    (h : Vanish N (s+1) x) (q : ∀ i < N+1, |shift N s P i| ≤ 2^22) :
    |dot (N+1) x P| ≤ 2^32*size (N+1) x := by
  obtain ⟨y,v,t⟩ := project N (s+1) P
  have b : dot (N+1) y (shift N s P) = dot (N+1) y (shift N s y) := by
    rw [shift_symm,dot_comm P,t _ (v.mono (Nat.le_succ _)).advance,dot_comm]
  have c := (le_abs_self _).trans (dot_bound y q)
  rw [b,shift_dot] at c
  have p := v.gap (Nat.succ_le_succ a)
  rw [shift_dot] at p
  have e : dot (N+1) y y ≤ 2^22*size (N+1) y := by
    linarith only [p,c,mul_le_mul_of_nonneg_right (eig_gap s) (square_nonneg (N+1) y)]
  have u : size (N+1) y ≤ 2^32 := by
    by_contra! j
    linarith only [size_le w y,e,mul_lt_mul_of_pos_right j (by linarith only [j] :
      0 < size (N+1) y)]
  rw [t _ h]
  exact dot_bound x fun _ hi => (bound_abs y hi).trans u

def Monomials (N m : ℕ) (x : Vec) :=
  ∀ k < m, ∑ i ∈ range (N+1), x i * (2*(i:ℝ)-N)^k = 0

lemma Monomials.vanish (h : Monomials N m x) : Vanish N m x := by
  have v (j r : ℕ) (p : j+r < m) :
      ∑ i ∈ range (N+1), x i * (2*(i:ℝ)-N)^r * newton j i = 0 := by
    induction j generalizing r with
    | zero => simpa [newton,fall_zero] using h r (by omega)
    | succ j ih =>
      have eq (i : ℕ) : x i * (2*(i:ℝ)-N)^r * newton (j+1) i =
          (1/2)*(x i * (2*(i:ℝ)-N)^(r+1)*newton j i)+
          ((N:ℝ)/2-j)*(x i*(2*(i:ℝ)-N)^r*newton j i) := by
        rw [newton,newton,fall_succ,pow_succ];ring
      simp only [eq,sum_add_distrib,←mul_sum]
      rw [ih (r+1) (by omega),ih r (by omega),mul_zero,mul_zero,zero_add]
  intro j hj
  rw [dot_comm]
  simpa only [dot,pow_zero,mul_one] using v j 0 (by omega)

end
end SphericalDesigns.Dense.Difference
