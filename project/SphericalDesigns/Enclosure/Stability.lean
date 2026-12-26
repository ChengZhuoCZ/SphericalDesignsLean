import SphericalDesigns.Enclosure.Energy

/-! A posteriori verification for the Bessel recurrence, II.
Up to the turning point, consecutive errors differ by at most 2(k+1)ε.
Beyond the turning point we apply the discrete maximum principle with
a quadratic barrier, using the terminal value from the projection bound. -/
namespace SphericalDesigns.Construction.Enclosure
open Real Finset
noncomputable section
set_option maxHeartbeats 1300000

structure Errors (N : ℕ) (a e : ℕ → ℝ) (ε : ℝ) : Prop where
  pos : 0 < ε
  nn : ∀ k, 0 ≤ a k
  inc : Monotone a
  first : |e 0| ≤ ε
  second : |e 1| ≤ ε
  last : |e N| ≤ ε
  defect : ∀ k, k+2 ≤ N → |e k + e (k+2) - a k*e (k+1)| ≤ ε

variable {N k j : ℕ} {a e : ℕ → ℝ} {ε : ℝ}

lemma increment (p : 0 ≤ ε) (k : ℕ)
    (h : |e k| ≤ ((k:ℝ)+1)^2*ε) (v : |e (k+1)-e k| ≤ 2*(((k:ℝ)+1)*ε)) :
    |e (k+1)| ≤ ((k:ℝ)+2)^2*ε := by
  linarith only [h,v,abs_sub_abs_le_abs_sub (e (k+1)) (e k),p]

lemma Errors.early (h : Errors N a e ε) (u : k+1 ≤ N) (b : a k ≤ 2) :
    Small (a k) (e k) (e (k+1)) (((k:ℝ)+1)*ε) ∧ |e k| ≤ ((k:ℝ)+1)^2*ε := by
  have ep := h.pos
  induction k with
  | zero =>
    simp only [Nat.cast_zero,zero_add,one_mul,one_pow]
    exact ⟨Small.initial (h.nn 0) h.first h.second,h.first⟩
  | succ k ih =>
    have t := h.inc (Nat.le_succ k)
    have d := t.trans b
    obtain ⟨f,g⟩ := ih (by omega) d
    have y := f.delta (h.nn k) d (by positivity)
    have v := f.next (h.nn k) d (by positivity) (h.defect k u)
    rw [Nat.cast_succ,show (k:ℝ)+1+1 = k+2 by ring,
      show ((k:ℝ)+2)*ε = ((k:ℝ)+1)*ε+ε by ring]
    exact ⟨v.mono (h.nn k) t,increment ep.le k g y⟩

def barrier (N k : ℕ) (ε : ℝ) :=
  (((N:ℝ)+1)^2 + ((k:ℝ)+1)*((N:ℝ)+1-k))*ε

lemma boundary (p : 0 ≤ ε) (h : j ≤ N) : ((j:ℝ)+1)^2*ε ≤ barrier N j ε := by
  have u : (j:ℝ) ≤ N := by exact_mod_cast h
  apply mul_le_mul_of_nonneg_right _ p
  refine le_trans (pow_le_pow_left₀ (by positivity) (add_le_add_right u (1:ℝ)) 2) ?_
  exact le_add_of_nonneg_right (mul_nonneg (by positivity) (by linarith only [u]))

lemma Errors.late (h : Errors N a e ε) (u : k+2 ≤ N) (b : 2 ≤ a k) :
    2*|e (k+1)| ≤ |e k| + |e (k+2)| + ε := by
  have z := le_trans (mul_le_mul_of_nonneg_right b (abs_nonneg (e (k+1))))
    (le_of_eq (show a k*|e (k+1)| = |a k*e (k+1)| by rw [abs_mul,abs_of_nonneg (h.nn k)]))
  apply z.trans
  have w := abs_sub_abs_le_abs_sub (a k * e (k+1)) (e k + e (k+2))
  rw [abs_sub_comm] at w
  linarith only [w,h.defect k u,abs_add_le (e k) (e (k+2))]

theorem Errors.dominated (h : Errors N a e ε) (u : j ≤ N) : |e j| ≤ barrier N j ε := by
  let f := fun i => |e i|-barrier N i ε
  have mem : j ∈ range (N+1) := mem_range.mpr (by omega)
  obtain ⟨k,b,hk⟩ := exists_max_image (range (N+1)) f ⟨j,mem⟩
  have cap : k ≤ N := Nat.le_of_lt_succ (mem_range.mp b)
  refine sub_nonpos.mp ((hk j mem).trans (sub_nonpos.mpr ?_))
  by_cases t : k = N
  · subst k
    refine h.last.trans (le_trans ?_ (boundary h.pos.le (le_refl N)))
    exact le_mul_of_one_le_left h.pos.le (one_le_pow₀ (by simp))
  cases k with
  | zero => exact h.first.trans (by simpa using boundary h.pos.le (Nat.zero_le N))
  | succ k =>
    by_cases w : a k ≤ 2
    · obtain ⟨v,f⟩ := h.early cap w
      have p := h.pos
      have y := increment p.le k f (v.delta (h.nn k) w (by positivity))
      refine y.trans ?_
      simpa only [Nat.cast_succ,show (k:ℝ)+1+1 = k+2 by ring] using boundary p.le cap
    · have u0 := h.late (k:=k) (by omega) (le_of_not_ge w)
      have a1 := hk k (mem_range.mpr (by omega))
      have a2 := hk (k+2) (mem_range.mpr (by omega))
      dsimp only [f,barrier] at a1 a2
      push_cast at a1 a2
      exfalso
      linarith only [a1,a2,h.pos,u0]

theorem Errors.bound (h : Errors N a e ε) (u : j ≤ N) :
    |e j| ≤ 2*((N:ℝ)+1)^2*ε := by
  have q : (j:ℝ) ≤ N := by exact_mod_cast u
  refine (h.dominated u).trans (mul_le_mul_of_nonneg_right ?_ h.pos.le)
  nlinarith only [sq_nonneg (j:ℝ),sq_nonneg ((N:ℝ)+1)]

end
end SphericalDesigns.Construction.Enclosure

