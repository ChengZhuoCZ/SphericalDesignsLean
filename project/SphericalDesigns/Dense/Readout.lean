import SphericalDesigns.Dense.Modes

/-! Interpretation of the projection on real measured harmonics and
of its derivative on the two unit tangent vectors. -/
namespace SphericalDesigns.Dense
open Finset Real Polar
open Construction.Latitude.PhysicalMass954.BoxCert (south east south_deriv east_deriv)
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2100000
set_option maxRecDepth 8192

def observation (t : ℕ) (p : Sphere2) := cutRows t (scaledRows t p)
def realTest (m k : ℕ) (p : Sphere2) := (measuredMode m k p).re
variable {t : ℕ}

lemma observe_mode (i : Modes t) (p : Sphere2) :
    observation t p i = realTest i.1.val i.2.val.val p := by
  have u := i.2.property.1
  simp only [observation,cut_apply,entryAt,scaledRows,PiLp.toLp_apply,realTest,
    measuredMode,test_eq_fm,Complex.re_ofReal_mul]
  split
  next z =>
    simp only [rval,Nat.sub_add_cancel u]
    simp only [modeScale,scaleEig,z,if_true,one_mul,Nat.cast_add]
    ring
  next z =>
    have y := Nat.sub_add_cancel (show 1 ≤ i.1.val by omega)
    simp only [rval,Nat.sub_add_cancel u,y,Bool.false_eq_true,if_false,Nat.add_sub_cancel_left,
      modeScale,scaleEig,if_neg z,Nat.cast_add]
    ring

lemma real_latlon (m k : ℕ) (θ φ : ℝ) :
    realTest m k (latlon θ φ) = trig true m φ * radialCol m k θ := by
  rw [realTest,measured_latlon,zpos]
  simp only [trig,if_true,Complex.re_ofReal_mul,Complex.add_re,Complex.ofReal_re,Complex.mul_re,
    Complex.ofReal_im,Complex.I_re,Complex.I_im];ring

def dir (θ φ : ℝ) (b : Bool) : Ambient := if b then south θ φ else east φ
def vec (m k : ℕ) (θ : ℝ) (b : Bool) := if b then northCol m k θ else eastCol m k θ

lemma readout (i : Modes t) (θ φ : ℝ) (u : sin θ ≠ 0) (b : Bool) :
    cutRows t (trueLinear t (latlon θ φ) (dir θ φ b)) i =
      trig b i.1.val φ * vec i.1.val i.2.val.val θ b := by
  let C := (EuclideanSpace.proj (𝕜:=ℝ) i).comp (cutRows t)
  have atPoint (θ φ : ℝ) :
      C (ambientRows t (latlon θ φ).val) = trig true i.1.val φ * radialCol i.1.val i.2.val.val θ := by
    rw [same_rows]
    exact (observe_mode i _).trans (real_latlon ..)
  let m := i.1.val
  let k := i.2.val.val
  cases b
  · have slope := ((smooth_rows t).differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt φ
      (east_deriv θ φ)
    have a : HasDerivAt (fun x => C (ambientRows t (latlon θ x).val)) _ φ :=
      C.hasFDerivAt.comp_hasDerivAt φ slope
    simp_rw [atPoint] at a
    have r := (((((hasDerivAt_id' φ).const_mul (m:ℝ)).cos).const_mul (realModeNorm m)).mul_const
      (radialCol m k θ))
    have e := a.unique r
    change C (trueLinear t (latlon θ φ) (sin θ • east φ)) = _ at e
    rw [map_smul,map_smul,smul_eq_mul] at e
    change C (trueLinear t (latlon θ φ) (east φ)) = trig false m φ * eastCol m k θ
    apply mul_left_cancel₀ u
    rw [e,eastCol,trig,if_neg (by decide : ¬false=true)]
    field_simp
  · have slope := ((smooth_rows t).differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt θ
      (south_deriv θ φ)
    have a : HasDerivAt (fun x => C (ambientRows t (latlon x φ).val)) _ θ :=
      C.hasFDerivAt.comp_hasDerivAt θ slope
    simp_rw [atPoint] at a
    exact a.unique ((radialDiff m k θ).hasDerivAt.const_mul (trig true m φ))

end
end SphericalDesigns.Dense
