import SphericalDesigns.Bessel.Arc

/-! Upward recurrence from the two elementary seeds. We derive it by
differentiating finite identities of the test functions. The factors
Bx are kept on the left, so there is no singularity at zero. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 1200000

def dJ (j : ℕ) := K j 1

theorem J_deriv (j : ℕ) (x : ℝ) : HasDerivAt (J j) (B*dJ j x) x := by
  simpa only [K_zero,dJ] using K_diff j 0 x

@[fun_prop] lemma J_cont (j : ℕ) : Continuous (J j) := K_zero j ▸ K_cont j 0
@[fun_prop] lemma dJ_cont (j : ℕ) : Continuous (dJ j) := K_cont j 1

lemma dJ_identity (j : ℕ) (x : ℝ) :
    (2*(j:ℝ)+1)*dJ j x = j*J (j-1) x - (j+1)*J (j+1) x := by
  simpa only [dim,K_zero,dJ] using K_step j 0 x

theorem J0 (x : ℝ) : J 0 x = sinc (B*x) := by
  have r := band_eval 1 (B*x) 0 false
  norm_num [band,wave] at r
  simp only [J,phase_zero,coef,prod,base,sineParity,P_zero,one_mul]
  change (∫ z in (-1:ℝ)..1, cos (B*x*z)) / 2 = _
  linarith only [r]

lemma J0_mul (x : ℝ) : B*x*J 0 x = sin (B*x) := by
  rw [J0]
  by_cases h : B*x = 0
  · simp [h]
  rw [sinc_of_ne_zero h]
  exact mul_div_cancel₀ _ h

lemma dJ0 (x : ℝ) : dJ 0 x = - J 1 x := by simpa using dJ_identity 0 x

lemma J1_mul (x : ℝ) : B*x*J 1 x = J 0 x - cos (B*x) := by
  have u := ((hasDerivAt_id' x).const_mul B).mul (J_deriv 0 x)
  have e : (fun t => B*t) * J 0 = fun t => sin (B*t) := funext J0_mul
  rw [e] at u
  have r := u.unique ((hasDerivAt_id' x).const_mul B).sin
  rw [dJ0] at r
  apply mul_left_cancel₀ B_pos.ne'
  linarith only [r]

lemma dJ1_mul (x : ℝ) : B*x*dJ 1 x = B*x*J 0 x - 2*J 1 x := by
  have u := ((hasDerivAt_id' x).const_mul B).mul (J_deriv 1 x)
  have e : (fun t => B*t) * J 1 = J 0 - fun t => cos (B*t) := funext J1_mul
  rw [e] at u
  have r := u.unique ((J_deriv 0 x).sub ((hasDerivAt_id' x).const_mul B).cos)
  rw [dJ0,←J0_mul] at r
  apply mul_left_cancel₀ B_pos.ne'
  linarith only [r]

def Rule (j : ℕ) := ∀ x, B*x*dJ (j+1) x = B*x*J j x - ((j:ℝ)+2)*J (j+1) x

lemma recur_of (j : ℕ) (h : Rule j) (x : ℝ) :
    B*x*(J j x + J (j+2) x) = (2*j+3)*J (j+1) x := by
  have r := dJ_identity (j+1) x
  rw [Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one] at r
  apply mul_left_cancel₀ (by positivity : (j:ℝ)+2 ≠ 0)
  linarith only [congrArg (fun y => B*x*y) r,congrArg (fun y => (2*j+3:ℝ)*y) (h x)]

lemma rule_step (j : ℕ) (h : Rule j)
    (u : ∀ x, B*x*dJ j x = (j:ℝ)*J j x - B*x*J (j+1) x) : Rule (j+1) := by
  intro x
  have t := ((hasDerivAt_id' x).const_mul B).mul ((J_deriv j x).add (J_deriv (j+2) x))
  have e : (fun y => B*y) * (J j + J (j+2)) =
    (fun y => (2*(j:ℝ)+3)*J (j+1) y) := funext (recur_of j h)
  rw [e] at t
  have q := t.unique ((J_deriv (j+1) x).const_mul _)
  have r := dJ_identity (j+1) x
  rw [Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one] at r
  simp only [Pi.add_apply] at q
  push_cast
  apply mul_left_cancel₀ B_pos.ne'
  linarith only [q,congrArg (fun y => B*y) r,congrArg (fun y => B*y) (u x)]

lemma dJ_form (j : ℕ) :
    Rule j ∧ ∀ x, B*x*dJ j x = (j:ℝ)*J j x - B*x*J (j+1) x := by
  induction j with
  | zero =>
    constructor
    · intro x
      simpa using dJ1_mul x
    · intro x
      simp [dJ0]
  | succ j ih =>
    refine ⟨rule_step j ih.1 ih.2,fun x => ?_⟩
    rw [ih.1]
    push_cast
    linarith only [recur_of j ih.1 x]

theorem J_step (j : ℕ) (x : ℝ) : B*x*(J j x+J (j+2) x) = (2*j+3)*J (j+1) x :=
  recur_of j (dJ_form j).1 x

end
end SphericalDesigns.Construction.Bessel
