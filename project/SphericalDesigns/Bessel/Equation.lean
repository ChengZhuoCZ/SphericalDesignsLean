import SphericalDesigns.Bessel.Recursion

/-! Unscaled spherical Bessel functions, and the regular form of the
equation for v j_l(v). None of the formulas divide by v. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset
noncomputable section
set_option maxHeartbeats 1200000

def jv (i : ℕ) (v : ℝ) := J i (v/B)
def dj (i : ℕ) (v : ℝ) := dJ i (v/B)
def eigen (i : ℕ) := (i:ℝ)*((i:ℝ)+1)
def radial (i : ℕ) (v : ℝ) := v*jv i v
def radial' (i : ℕ) (v : ℝ) := jv i v + v*dj i v
def radial'' (i : ℕ) (v : ℝ) := ((i:ℝ)+1)*dj i v - (jv (i+1) v + v*dj (i+1) v)

@[fun_prop] lemma jv_cont (i : ℕ) : Continuous (jv i) :=
  (J_cont _).comp (continuous_id.div_const _)
@[fun_prop] lemma dj_cont (i : ℕ) : Continuous (dj i) :=
  (dJ_cont _).comp (continuous_id.div_const _)
@[fun_prop] lemma radial_cont (i : ℕ) : Continuous (radial i) := continuous_id.mul (jv_cont _)
@[fun_prop] lemma radial'_cont (i : ℕ) : Continuous (radial' i) :=
  (jv_cont _).add (continuous_id.mul (dj_cont _))

lemma jv_B (i : ℕ) (x : ℝ) : jv i (B*x) = J i x := by
  rw [jv,mul_div_cancel_left₀ _ B_pos.ne']
lemma dj_B (i : ℕ) (x : ℝ) : dj i (B*x) = dJ i x := by
  rw [dj,mul_div_cancel_left₀ _ B_pos.ne']

theorem jv_diff (i : ℕ) (v : ℝ) : HasDerivAt (jv i) (dj i v) v := by
  convert (J_deriv i (v/B)).comp v ((hasDerivAt_id' v).div_const B) using 1
  have p := B_pos
  unfold dj
  field_simp

lemma jv_zero (v : ℝ) : jv 0 v = sinc v := by rw [jv,J0,mul_div_cancel₀ _ B_pos.ne']

lemma jv_one (v : ℝ) : v*jv 1 v = jv 0 v - cos v := by
  simpa only [jv,mul_div_cancel₀ _ B_pos.ne'] using J1_mul (v/B)

lemma jv_next (i : ℕ) (v : ℝ) : v*(jv i v + jv (i+2) v) = (2*i+3)*jv (i+1) v := by
  simpa only [jv,mul_div_cancel₀ _ B_pos.ne'] using J_step i (v/B)

lemma dj_lower (i : ℕ) (v : ℝ) :
    v*dj (i+1) v = v*jv i v - ((i:ℝ)+2)*jv (i+1) v := by
  simpa only [dj,jv,mul_div_cancel₀ _ B_pos.ne'] using (dJ_form i).1 (v/B)

lemma dj_upper (i : ℕ) (v : ℝ) : v*dj i v = i*jv i v - v*jv (i+1) v := by
  simpa only [dj,jv,mul_div_cancel₀ _ B_pos.ne'] using (dJ_form i).2 (v/B)

lemma dj_formula (i : ℕ) (v : ℝ) :
    dim i * dj i v = i*jv (i-1) v - ((i:ℝ)+1)*jv (i+1) v := dJ_identity i (v/B)

lemma radial_alt (i : ℕ) (v : ℝ) : radial' i v = ((i:ℝ)+1)*jv i v - v*jv (i+1) v := by
  rw [radial',dj_upper]
  ring

theorem radial_diff (i : ℕ) (v : ℝ) : HasDerivAt (radial i) (radial' i v) v := by
  convert (hasDerivAt_id' v).mul (jv_diff i v) using 1
  rw [radial',one_mul]

theorem radial'_diff (i : ℕ) (v : ℝ) : HasDerivAt (radial' i) (radial'' i v) v := by
  rw [show radial' i = (fun x => ((i:ℝ)+1)*jv i x) - radial (i+1) from funext (radial_alt i)]
  exact ((jv_diff i v).const_mul _).sub (radial_diff (i+1) v)

theorem equation (i : ℕ) (v : ℝ) : v*radial'' i v = (eigen i - v^2)*jv i v := by
  rw [radial'',dj_lower,eigen]
  linarith only [congrArg (fun z => ((i:ℝ)+1)*z) (dj_upper i v)]

lemma adjacent_diff (i : ℕ) (v : ℝ) :
    v*(dj i v*jv (i+1) v+jv i v*dj (i+1) v) =
      v*(jv i v^2-jv (i+1) v^2) - 2*jv i v*jv (i+1) v := by
  linarith only [congrArg (fun z => z*jv (i+1) v) (dj_upper i v),
    congrArg (fun z => z*jv i v) (dj_lower i v)]

end
end SphericalDesigns.Construction.Bessel
