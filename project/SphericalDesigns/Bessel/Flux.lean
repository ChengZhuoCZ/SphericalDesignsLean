import SphericalDesigns.Bessel.Oscillation

/-! The energy flux between two adjacent Legendre modes. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 900000

lemma base_step (m : ℕ) (x : ℝ) : test m 1 x = up (base (m+1) x) := by
  ext z
  simp [test,up,base]

lemma base_back (m : ℕ) (x : ℝ) : base (m+1+1) x = base m x := by
  ext z
  simp [base,sineParity]

lemma coef_deriv (m j : ℕ) (x : ℝ) : HasDerivAt (fun t => coef (base m t) j)
    (B*signAt m*coef (up (base (m+1) x)) j) x := by
  have h := (integral_chain m 0 _ (continuous_P j) (-1) 1 x).div_const 2
  simp only [Nat.zero_add,Nat.add_zero,←base_eq,base_step] at h
  simpa only [coef,prod,mul_div_assoc] using h

lemma coef_shift (j : ℕ) {f : ℝ → ℝ} (c : Continuous f) :
    dim j*coef (up f) j = j*coef f (j-1) + (j+1)*coef f (j+1) := by
  simp only [coef]
  linarith only [shift j c]

def slope (j : ℕ) (x : ℝ) :=
  B*((j:ℝ)*J (j-1) x - ((j:ℝ)+1)*J (j+1) x)/dim j

theorem J_diff (j : ℕ) (x : ℝ) : HasDerivAt (J j) (slope j x) x := by
  convert (coef_deriv j j x).const_mul (phase j) using 1
  rw [slope,div_eq_iff (dim_pos _).ne']
  have e : j * J (j-1) x = phase j * signAt j * (j:ℝ) * coef (base (j+1) x) (j-1) := by
    cases j with
    | zero => simp
    | succ j =>
      rw [base_back,Nat.add_sub_cancel,J,mul_comm (phase (j+1)),phase_next]
      ring
  rw [e,J,phase_succ]
  linarith only [congrArg (fun z => B*phase j*signAt j*z) (coef_shift j (base_cont (j+1) x))]

def flux (j : ℕ) (x : ℝ) := 2*B*j*J (j-1) x*J j x

lemma next_flux (j : ℕ) (x : ℝ) : flux (j+1) x = 2*B*(j+1)*J j x*J (j+1) x := by
  simp [flux]

lemma mass_diff (j : ℕ) (x : ℝ) :
    HasDerivAt (mass j) (flux j x - flux (j+1) x) x := by
  convert ((J_diff j x).pow 2).const_mul (dim j) using 1
  rw [next_flux,flux,slope]
  have h := dim_pos j
  norm_num
  field_simp

theorem tail_diff (n : ℕ) (x : ℝ) : HasDerivAt (tail n) (flux n x) x := by
  induction n with
  | zero =>
    unfold tail
    simpa [tail,flux] using hasDerivAt_const x (1:ℝ)
  | succ n ih =>
    rw [show tail (n+1) = fun t => tail n t - mass n t from funext (tail_step n)]
    convert ih.sub (mass_diff n x) using 1
    ring

end
end SphericalDesigns.Construction.Bessel
