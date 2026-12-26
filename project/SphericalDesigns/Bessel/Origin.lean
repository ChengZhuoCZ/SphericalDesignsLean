import SphericalDesigns.Bessel.Jets

/-! The identity between the radial potential and xG. This also relates
the derivative of xG to the local meridional component, with the sign
reversed at the south pole. -/
namespace SphericalDesigns.Construction.Bessel
open Real Low MeridianFourier SphericalDesigns.Polar
open scoped Polynomial
noncomputable section
set_option maxHeartbeats 1100000

def angle (L n : ℕ) (s : Bool) (x : ℝ) := turn L s (β L n*x)/L

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}

lemma angle_sin (lp : 0 < (L:ℝ)) (n : ℕ) (s : Bool) (x : ℝ) :
    sin (angle L n s x) = sin (β L n*x/L) := by
  cases s
  · rfl
  · rw [angle,turn,if_pos rfl,show (π*L-β L n*x)/L = π-β L n*x/L by field_simp,sin_pi_sub]

lemma angle_diff (L n : ℕ) (s : Bool) (x : ℝ) :
    HasDerivAt (angle L n s) (Low.dir s*β L n/L) x := by
  cases s
  · simpa only [Low.dir,Bool.false_eq_true,if_false,one_mul,mul_one] using
      (((hasDerivAt_id' x).const_mul (β L n)).div_const (L:ℝ))
  · simpa only [Low.dir,if_true,neg_one_mul,mul_one] using
      ((((hasDerivAt_id' x).const_mul (β L n)).const_sub (π*L)).div_const (L:ℝ))

lemma angle_smooth (L n : ℕ) (s : Bool) : ContDiff ℝ ⊤ (angle L n s) := by
  unfold angle turn
  cases s <;> simp only [Bool.false_eq_true,if_false,if_true] <;> fun_prop

lemma polynomial_smooth (p : ℝ[X]) : ContDiff ℝ ⊤ (fun y : ℝ => p.eval y) := by
  induction p using Polynomial.induction_on' with
  | add p q u w => simpa only [Polynomial.eval_add] using u.add w
  | monomial j c => simp only [Polynomial.eval_monomial]; fun_prop

theorem xG (g : Counts.Grid L n row) (m : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (x : ℝ) :
    x*G m L n v s x = (((m+1:ℕ):ℝ)*L/β L n)*channel (m+1) k v (angle L n s x) := by
  have h : x*sinc (β L n*x/L) = (L:ℝ)/β L n*sin (angle L n s x) := by
    rw [angle_sin g.positive]
    by_cases e : x = 0
    · simp [e]
    have p := (beta g).1
    have l := g.positive
    rw [sinc_of_ne_zero (div_ne_zero (mul_ne_zero p.ne' e) l.ne')]
    field_simp
  rw [G,←mul_assoc,h,channel_poly]
  change _ * (((m+1:ℕ):ℝ)*sin (angle L n s x)^m*
    (channelPoly (m+1) k v).eval (cos (angle L n s x))) = _
  rw [pow_succ]
  ring

theorem xG_diff (g : Counts.Grid L n row) (m : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (x : ℝ) :
    HasDerivAt (fun u => u*G m L n v s u) (((m+1:ℕ):ℝ)*V m L n v s x) x := by
  have h := ((channel_north (m+1) k v (angle L n s x)).comp x
    (angle_diff L n s x)).const_mul (((m+1:ℕ):ℝ)*L/β L n)
  simp_rw [xG g]
  convert h using 1
  have p := (beta g).1
  have l := g.positive
  simp only [V,comp,Bool.false_eq_true,if_false,north_eval,angle]
  field_simp

lemma origin (g : Counts.Grid L n row) (m : ℕ) (v : Fin (k+1) → ℝ) (s : Bool)
    {p : ℕ} (lt : p < m+1) :
    iteratedDeriv p (fun u => u*G m L n v s u) 0 = 0 := by
  let F := fun x => sin (angle L n s x)
  let Q := fun x => (((m+1:ℕ):ℝ)*L/β L n)*(channelPoly (m+1) k v).eval (cos (angle L n s x))
  have eq : (fun u => u*G m L n v s u) = (fun x => F x ^ (m+1) * Q x) := by
    funext x
    dsimp only [F,Q]
    rw [xG g,channel_poly]
    ring
  have f : ContDiff ℝ ⊤ F := (angle_smooth L n s).sin
  have c : ContDiff ℝ ⊤ Q := contDiff_const.mul
    ((polynomial_smooth _).comp ((angle_smooth L n s).cos))
  have zero : F 0 = 0 := by simp [F,angle_sin g.positive]
  rw [eq]
  exact factor_vanish p (m+1) f c _ zero lt

lemma Spectrum.xjet (h : Spectrum m L n v s A) (p : ℕ) (x : ℝ) :
    iteratedDeriv (p+1) (fun u => u*G m L n v s u) x =
    x * realJet (gap L n) L A m (p+1) x + ((p+1:ℕ):ℝ)*realJet (gap L n) L A m p x := by
  let F := realJet (gap L n) L A m
  have eq0 : G m L n v s = F 0 := (h.jet_eq 0)
  induction p generalizing x with
  | zero =>
    rw [iteratedDeriv_succ,iteratedDeriv_zero,eq0]
    have e := ((hasDerivAt_id' x).mul (realJet_diff (gap L n) L A m 0 x)).deriv
    change deriv (id * F 0) x = _
    refine e.trans ?_
    simp [F,add_comm]
  | succ p ih =>
    have eq : iteratedDeriv (p+1) (fun u => u*G m L n v s u) =
        (fun z => z*F (p+1) z + ((p+1:ℕ):ℝ)*F p z) := funext ih
    rw [iteratedDeriv_succ,eq]
    have u := ((hasDerivAt_id' x).mul (realJet_diff (gap L n) L A m (p+1) x))
    have e := (u.add ((realJet_diff (gap L n) L A m p x).const_mul ((p+1:ℕ):ℝ))).deriv
    change deriv (id * F (p+1) + (fun x => ((p+1:ℕ):ℝ) * F p x)) x = _
    refine e.trans ?_
    push_cast
    ring

lemma Spectrum.zero_jet (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    {p : ℕ} (small : p < m) : jet (gap L n) L A m p 0 = 0 := by
  have e := origin g m v s (show p+1 < m+1 by omega)
  rw [h.xjet,zero_mul,zero_add,realJet] at e
  have sn : signProd m p ≠ 0 := abs_pos.mp (by rw [signProd_norm]; norm_num)
  have bp := B_pos
  exact (mul_eq_zero.mp ((mul_eq_zero.mp e).resolve_left (by positivity))).resolve_left
    (mul_ne_zero (pow_ne_zero _ bp.ne') sn)

end
end SphericalDesigns.Construction.Bessel
