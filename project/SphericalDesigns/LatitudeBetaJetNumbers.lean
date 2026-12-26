import SphericalDesigns.LatitudeBetaJetCells
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Finset SphereCert.Support
noncomputable section
set_option maxHeartbeats 1100000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024
def Q300:ℕ:=2^300
def cfreq(k:ℤ)(u:ℚ):ℚ:=u-2*(k:ℚ)*center
def radius(k:ℤ):ℚ:=2*|(k:ℚ)|/2^396
def argBox(k:ℤ)(u:ℚ):ZBox:=widenBy Q300 (ratCell Q300 (cfreq k u)) (radius k)
theorem arg_ok(k:ℤ)(u:ℚ):(argBox k u).Holds Q300 (ν k u):=by
 apply widenBy_sound (ratCell_sound ..)
 unfold cfreq radius ν;push_cast
 rw[show (u:ℝ)-2*π*k-(u-2*(k:ℝ)*(center:ℝ))= - (2*(k:ℝ))*(π-(center:ℝ)) by ring,abs_mul,abs_neg,abs_mul,abs_of_nonneg (by norm_num:0≤(2:ℝ))]
 exact (mul_le_mul_of_nonneg_left pi_close (mul_nonneg (by norm_num) (abs_nonneg _))).trans_eq (by ring)
def momentCell(k:ℤ)(u:ℚ)(s:Bool)(r:ℕ):ZBox:=evalMoment Q300 r 256 s (argBox k u)
/-- All shifted beta moments used by both polarizations. At |k|≤125 and |u|≤2,
the scaled frequency has modulus ≤40; only exact dyadic integers and rational
moment coefficients are used. No FFT or Arb result is a hypothesis. -/
theorem real_beta_moment(k:ℤ)(u:ℚ)(s:Bool)(r:ℕ)(hk:|k|≤125)(hu:|u|≤2):
 (momentCell k u s r).Holds Q300 (jetMoment s r (ν k u)):=by
 apply evalMoment_sound (by decide:0<Q300) (by decide +kernel) (arg_ok k u) _ s r
 have v:|(k:ℝ)|≤125:=by exact_mod_cast hk
 have z:|(u:ℝ)|≤2:=by exact_mod_cast hu
 unfold ν;apply (abs_sub ..).trans
 rw[abs_mul,abs_of_nonneg (show 0≤2*π by positivity)]
 have p:=mul_le_mul_of_nonneg_left v (show 0≤2*π by positivity)
 linarith only[p,z,pi_lt_d6]
#print axioms real_beta_moment
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
