import SphericalDesigns.RadialDirichlet
import SphericalDesigns.SphereOrthonormality
import SphericalDesigns.MeasuredColumns
open MeasureTheory
open scoped Interval BigOperators
namespace SphericalDesigns.Polar
noncomputable section
def gradNorm (m k:ℕ):ℝ:=waveNorm m k*eigInv m k

lemma gradNorm_spec (m k:ℕ)(h:0<m+k): (gradNorm m k)^2*spec (m+k)=(waveNorm m k)^2:=by
  have p:0<((m:ℝ)+k)*((m:ℝ)+k+1):=by
    apply mul_pos
    · exact_mod_cast h
    · positivity
  simp only [gradNorm,eigInv,spec,mul_pow,div_pow,one_pow,Real.sq_sqrt p.le,Nat.cast_add]
  have hk:0<(m:ℝ)+k:=by exact_mod_cast h
  field_simp [p.ne',hk.ne']

/-- Latitude/east tangent entries in the paper expressed with no hidden
associated-Legendre convention. The meridional entry extends to the pole. -/
lemma north_core (m k:ℕ)(θ:ℝ) : northCol (m+1) k θ=
  gradNorm (m+1) k*(Real.sin θ)^m*merCore m ((m+1)+k) (Real.cos θ) :=by
  have d:=(((((Real.hasDerivAt_sin θ).pow (m+1)).const_mul (waveNorm (m+1) k)).mul
      (rawAngleD (m+1) ((m+1)+k) θ)).mul_const (eigInv (m+1) k))
  rw[show northCol (m+1) k θ=_ from d.deriv]
  simp only [Pi.pow_apply,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one,merCore,gradNorm]
  rw[pow_succ (Real.sin θ) m]
  have e:1-(Real.cos θ)^2=(Real.sin θ)^2:=by linarith only[Real.sin_sq_add_cos_sq θ]
  rw[e];ring

lemma east_core (m k:ℕ)(θ:ℝ)(h:Real.sin θ≠0) : eastCol (m+1) k θ=
  gradNorm (m+1) k*(Real.sin θ)^m*((m:ℝ)+1)*rawWave (m+1) ((m+1)+k) (Real.cos θ):=by
  unfold eastCol radialCol actualWave gradNorm
  rw[pow_succ (Real.sin θ) m]
  push_cast;field_simp [h] <;> ring

def gradPair (m k j:ℕ)(x:ℝ):ℝ:=gradNorm (m+1) k*gradNorm (m+1) j*
       pairDir m ((m+1)+k) ((m+1)+j) x

lemma gradPair_cont (m k j:ℕ):Continuous (gradPair m k j):=by
  exact continuous_const.mul (pairDir_cont ..)

lemma true_gradient_pair (m k j:ℕ)(θ:ℝ)(h:Real.sin θ≠0):
   northCol (m+1) k θ*northCol (m+1) j θ+
   eastCol (m+1) k θ*eastCol (m+1) j θ=
   gradPair m k j (Real.cos θ):=by
  simp only [north_core,east_core _ _ _ h,gradPair,pairDir,W]
  rw[show 1-(Real.cos θ)^2=(Real.sin θ)^2 by linarith only[Real.sin_sq_add_cos_sq θ],pow_right_comm]
  ring

/-- Positive-order normalized derivative columns have the identity Gram
matrix under genuine spherical averaging; both meridian and east parts are
included. -/
theorem gradient_orthonormal (m k j:ℕ):
    (∫x:ℝ in -1..1, gradPair m k j x)/2=(if k=j then 1 else 0):=by
  simp only [gradPair,intervalIntegral.integral_const_mul]
  rw[show m+1+k=m+k+1 by omega,pairDir_integral]
  by_cases eq:k=j
  · subst j; rw[if_pos rfl]
    have a:=gradNorm_spec (m+1) k (by omega)
    have b:=normalized_radialL2 (m+1) k
    rw[show m+1+k=m+k+1 by omega] at a b ⊢
    linear_combination (radInn (m+1) (m+k+1) (m+k+1))/2*a+b/2
  · rw[radInn_degree_ne (m+1) (m+k+1) ((m+1)+j) (by omega) (by omega) (by omega)]
    simp [eq]

end
end SphericalDesigns.Polar
