import SphericalDesigns.LegendreODE
import SphericalDesigns.Interval.TangentBoxes
open Set
namespace SphericalDesigns.Polar
noncomputable section
def geodesicHeight (c v s:ℝ):ℝ:=c*Real.cos s+v*Real.sin s
def geodesicSpeed (c v s:ℝ):ℝ:=c*(-Real.sin s)+v*Real.cos s
def zonalFactor (l:ℕ):ℝ:=waveNorm 0 l*eigInv 0 l
def zonalPath (l:ℕ) (c v s:ℝ):ℝ:=zonalFactor l*rawWave 0 l (geodesicHeight c v s)

lemma heightD (c v s:ℝ): HasDerivAt (geodesicHeight c v) (geodesicSpeed c v s) s:=
  ((Real.hasDerivAt_cos s).const_mul c).add ((Real.hasDerivAt_sin s).const_mul v)
lemma speedD (c v s:ℝ): HasDerivAt (geodesicSpeed c v) (-(geodesicHeight c v s)) s:=by
  convert (((Real.hasDerivAt_sin s).neg.const_mul c).add ((Real.hasDerivAt_cos s).const_mul v)) using 1
  dsimp[geodesicHeight];ring

lemma zonal_path_D (l:ℕ) (c v s:ℝ): HasDerivAt (zonalPath l c v)
   (zonalFactor l*(rawWave 1 l (geodesicHeight c v s)*geodesicSpeed c v s)) s:=
   (((rawD 0 l _).comp s (heightD c v s)).const_mul (zonalFactor l))

lemma radial_zonal (l:ℕ) (θ:ℝ):
    radialCol 0 l θ=zonalFactor l*rawWave 0 l (Real.cos θ):=by
  simp[radialCol,actualWave,zonalFactor];ring

lemma north_zonal (l:ℕ)(θ:ℝ):northCol 0 l θ=
  zonalFactor l*(rawWave 1 l (Real.cos θ)*(-Real.sin θ)):=by
  rw[northCol,show radialCol 0 l=fun s=>zonalFactor l*rawWave 0 l (Real.cos s) by
    funext s;exact radial_zonal ..]
  exact ((rawAngleD 0 l θ).const_mul _).deriv

theorem zonal_path_DD (l:ℕ) (c v:ℝ): deriv (deriv (zonalPath l c v)) 0 =
    zonalFactor l*(rawWave 2 l c*v^2-c*rawWave 1 l c):=by
  rw[show deriv (zonalPath l c v)=fun s=>zonalFactor l*(rawWave 1 l (geodesicHeight c v s)*geodesicSpeed c v s) by
    funext s;exact (zonal_path_D ..).deriv]
  have h := (((((rawD 1 l _).comp 0 (heightD c v 0)).mul (speedD c v 0))).const_mul (zonalFactor l)).deriv
  simp only [Function.comp_def,Pi.mul_apply] at h
  rw[h]
  simp only [geodesicHeight,geodesicSpeed,Real.cos_zero,Real.sin_zero,neg_zero,mul_zero,mul_one,add_zero,zero_add];ring

/-- Manuscript Appendix C p.6's two *actual* zonal Hessian eigenvalues.
u is the component of the unit tangent along the meridian. The first column
is meridional; the second is east. The expression has no arbitrary
coordinates once the scaled actual zonal and meridional columns are supplied. -/
theorem zonal_hessian_direction (n:ℕ) (θ u:ℝ) (hs:Real.sin θ≠0):
  let l:=n+1
  let c:=Real.cos θ/Real.sin θ*northCol 0 l θ
  deriv (deriv (zonalPath l (Real.cos θ) (-u*Real.sin θ))) 0 =
      u^2*(-((l:ℝ)*(l+1))*radialCol 0 l θ - c)+(1-u^2)*c :=by
  dsimp only
  rw[zonal_path_DD,north_zonal,radial_zonal]
  have h:=realDegreeODE n 0 (Real.cos θ)
  simp only[Nat.cast_zero,zero_add,zero_mul,sub_zero] at h
  have trig:1-(Real.cos θ)^2=(Real.sin θ)^2:=by linarith [Real.sin_sq_add_cos_sq θ]
  rw[trig] at h
  have c:(Real.cos θ/Real.sin θ)*(zonalFactor (n+1)*(rawWave 1 (n+1) (Real.cos θ)* -Real.sin θ))=
      -zonalFactor (n+1)*Real.cos θ*rawWave 1 (n+1) (Real.cos θ):=by field_simp <;> ring
  rw[c];push_cast
  linear_combination u^2*zonalFactor (n+1)*h
end
end SphericalDesigns.Polar
