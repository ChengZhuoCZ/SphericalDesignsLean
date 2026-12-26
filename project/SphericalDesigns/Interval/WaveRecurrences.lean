import SphericalDesigns.Interval.AnalyticToCells

namespace SphereCert.Support

def invPosB (s:ℤ) (a:ZBox) : ZBox := ⟨s*s/a.hi,ceilDiv (s*s) a.lo⟩

theorem invPosB_sound {s:ℤ} {a:ZBox} {x:ℝ} (hs:0<s) (hl:0<a.lo) (h:a.Holds s x) :
    (invPosB s a).Holds s (1/x) := by
  have s' : (0:ℝ)<s := by exact_mod_cast hs
  have l : (0:ℝ)<a.lo := by exact_mod_cast hl
  have sx : (0:ℝ)<s*x := l.trans_le h.1
  have xx : 0<x := (mul_pos_iff_of_pos_left s').mp sx
  have hh : (0:ℝ)<a.hi := sx.trans_le h.2
  have hi : (0:ℤ)<a.hi := by exact_mod_cast hh
  have lb : ((s*s/a.hi:ℤ):ℝ) * a.hi ≤ (s:ℝ)*s := by exact_mod_cast floorMul_le (s*s) hi
  have ub : (s:ℝ)*s ≤ (ceilDiv (s*s) a.lo:ℝ)*a.lo := by exact_mod_cast le_ceilMul (s*s) hl
  change ((s*s/a.hi:ℤ):ℝ)≤s*(1/x) ∧ s*(1/x)≤(ceilDiv (s*s) a.lo:ℝ)
  rw [mul_one_div]; constructor
  · apply le_trans ((le_div_iff₀ hh).2 lb)
    apply (div_le_div_iff₀ hh xx).2
    calc
      _ = (s:ℝ)*(s*x) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left h.2 s'.le
  · apply le_trans _ ((div_le_iff₀ l).2 ub)
    apply (div_le_div_iff₀ xx l).2
    calc
      (s:ℝ)*a.lo ≤ (s:ℝ)*(s*x) := mul_le_mul_of_nonneg_left h.1 s'.le
      _ = _ := by ring

def powB (s:ℤ) (a:ZBox) : ℕ→ZBox
  | 0 => ⟨s,s⟩
  | n+1 => mulOut s (powB s a n) a

theorem powB_sound {s:ℤ} {a:ZBox} {x:ℝ} (hs:0<s) (h:a.Holds s x)
    (n:ℕ) : (powB s a n).Holds s (x^n) := by
  induction n with
  | zero => simp [powB,ZBox.Holds]
  | succ n ih => simpa[powB,pow_succ] using mulOut_sound hs ih h

def stepB (s:ℤ) (c β x u v:ZBox) : ZBox :=
  plusB (mulOut s (mulOut s c x) v) (negB (mulOut s β u))

/-- Orthogonal-polynomial recurrence; c, β, x, the two seeds can be any signed boxes
having the given real meanings. This result does not assume either polynomial is nonzero. -/
theorem stepB_sound {s:ℤ} (hs:0<s) {c b x u v:ZBox} {C B X U V:ℝ}
    (hc:c.Holds s C) (hb:b.Holds s B) (hx:x.Holds s X) (hu:u.Holds s U) (hv:v.Holds s V) :
    (stepB s c b x u v).Holds s (C*X*V-B*U) := by
  simpa [sub_eq_add_neg,stepB] using plusB_sound
    (mulOut_sound hs (mulOut_sound hs hc hx) hv) (negB_sound (mulOut_sound hs hb hu))

def evalWaves (s:ℤ) (c β:ℕ→ZBox) (x u v:ZBox) : ℕ→ZBox×ZBox
  | 0 => (u,v)
  | n+1 => let z:=evalWaves s c β x u v n
           (z.2,stepB s (c n) (β n) x z.1 z.2)

/-- Matrix-free semantic correctness of every step given the normalized Jacobi
three-term law of the intended analytic sequence. That identification must be proved separately. -/
theorem evalWaves_sound {s:ℤ} (hs:0<s) {c β:ℕ→ZBox} {x u v:ZBox}
    {C B f:ℕ→ℝ} {X:ℝ} (hc:∀n,(c n).Holds s (C n)) (hb:∀n,(β n).Holds s (B n))
    (hx:x.Holds s X) (hu:u.Holds s (f 0)) (hv:v.Holds s (f 1))
    (hrec:∀n, f (n+2)=C n*X*f (n+1)-B n*f n) (n:ℕ) :
    ((evalWaves s c β x u v n).1).Holds s (f n) ∧
    ((evalWaves s c β x u v n).2).Holds s (f (n+1)) := by
  induction n with
  | zero => exact ⟨hu,hv⟩
  | succ n ih =>
    change ((evalWaves s c β x u v n).2).Holds s (f (n+1)) ∧
      (stepB s (c n) (β n) x (evalWaves s c β x u v n).1
        (evalWaves s c β x u v n).2).Holds s (f (n+2))
    rw [hrec n];exact ⟨ih.2,stepB_sound hs (hc n) (hb n) hx ih.1 ih.2⟩

#print axioms invPosB_sound
#print axioms evalWaves_sound
end SphereCert.Support
