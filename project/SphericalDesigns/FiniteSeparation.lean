import SphericalDesigns.PolarGeometry
import Mathlib.Analysis.Real.Pi.Bounds
import SphericalDesigns.Separation
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section
/-- If distinct latitude groups are separated by even the weaker central
half-step, the actual Euclidean chord is more than twice the allowed radius
0.105/L. No approximations of the Riemannian distance are used. -/
theorem seed_latitude_margin (L:ℝ) {θ φ η ψ:ℝ} (hL:0<L)
    (ht:θ∈Set.Icc 0 Real.pi) (he:η∈Set.Icc 0 Real.pi) (hsep:1/(2*L) < |θ-η|):
    2*((21:ℝ)/200/L)< dist (latlon θ φ) (latlon η ψ) :=by
  have p:=Real.pi_pos
  have bound:=latitude_chord_lower (φ:=φ) (ψ:=ψ) ht he
  have pos:0<2/Real.pi:=by positivity
  apply lt_of_lt_of_le _ bound
  apply lt_trans _ (mul_lt_mul_of_pos_left hsep pos)
  field_simp
  nlinarith [Real.pi_lt_four]

/-- Same rotated or split ring group: the only information on the longitude
difference required here is the exact half-step lower bound for its sine. -/
theorem seed_longitude_margin (L q:ℝ) {θ φ η ψ:ℝ} (hL:0<L) (hq:0<q)
    (ht:q<4*L*Real.sin θ) (he:q<4*L*Real.sin η)
    (hphase:1/q≤|Real.sin ((φ-ψ)/2)|):
    1/(2*L)<dist (latlon θ φ) (latlon η ψ) :=by
  let u:=q/(4*L)
  have up:0<u:=by dsimp[u];positivity
  have a:u<Real.sin θ:=by apply (div_lt_iff₀ (show (0:ℝ)<4*L by positivity)).mpr;linarith
  have b:u<Real.sin η:=by apply (div_lt_iff₀ (show (0:ℝ)<4*L by positivity)).mpr;linarith
  have sq₁ : u*u < Real.sin θ*Real.sin η:=mul_lt_mul_of_pos_right a up |>.trans
    (mul_lt_mul_of_pos_left b (up.trans a))
  have sq₂ : (1/q)^2≤ Real.sin ((φ-ψ)/2)^2:= by
    simpa only [sq_abs] using sq_le_sq₀ (by positivity:0≤1/q) (abs_nonneg _) |>.mpr hphase
  have h := (mul_lt_mul_of_pos_right sq₁ (show 0<(1/q)^2 by positivity)).trans_le
     (mul_le_mul_of_nonneg_left sq₂ (mul_nonneg (up.trans a).le (up.trans b).le))
  have ut:4*(u*u*(1/q)^2)=(1/(2*L))^2:=by dsimp[u];field_simp;ring
  apply (sq_lt_sq₀ (by positivity) dist_nonneg).mp
  rw[chordSqSplit,←ut]
  nlinarith [sq_nonneg (Real.sin ((θ-η)/2))]

end
end SphericalDesigns.Polar
