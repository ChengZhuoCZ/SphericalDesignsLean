import SphericalDesigns.LatitudeSharedBetaSeed
import SphericalDesigns.LatitudeBetaCellsRec
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support
noncomputable section
set_option maxHeartbeats 780000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1024
private lemma enough:40^(2*128+2)*Q300≤(2*128+2).factorial:=by decide +kernel
def seed300(k:ℤ)(u:ℚ):ZBox×ZBox:=
 let r:=bothScan Q300 (argBox k u) 128
 (padOne r.2.1,negB (padOne r.2.2))
lemma vmax(k:ℤ)(u:ℚ)(hk:|k|≤125)(hu:|u|≤2):|ν k u| *D≤40:=by
 have a:(abs (k:ℝ))≤125:=by exact_mod_cast hk
 have b:(abs (u:ℝ))≤2:=by exact_mod_cast hu
 have w:=mul_le_mul_of_nonneg_left a (show 0≤2*π by positivity)
 have f:=abs_sub (u:ℝ) (2*π*k)
 rw[abs_mul,abs_of_nonneg (show 0≤2*π by positivity)] at f
 unfold ν D;linarith only[w,b,f,pi_lt_d6]
theorem two_seeds(k:ℤ)(u:ℚ)(hk:|k|≤125)(hu:|u|≤2):
 let z:=seed300 k u
 z.1.Holds Q300 (br 0 (ν k u)) ∧ z.2.Holds Q300 (br 1 (ν k u)):=by
 let s:=ν k u
 have qp:0<Q300:=by decide
 have e:=bothScan_sound qp (arg_ok k u) 128
 have x0:=series_error (2*128+1) s
 have x1:=jetMoment_error true 1 (2*128+1) s
 rw[poly_even] at x0;rw[slope_poly] at x1
 have s0:0≤|s| *D:=mul_nonneg (abs_nonneg _) dpos.le
 have bound:(|s| *D)^(2*128+2)/(((2*128+2).factorial:ℕ):ℝ)≤1/(Q300:ℝ):=by
  have cut:(40:ℝ)^(2*128+2)*Q300≤((2*128+2).factorial:ℝ):=by exact_mod_cast enough
  rw[div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  apply le_trans (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ s0 (vmax k u hk hu) _) (by positivity)) cut
 have zero:br 0 s=rc s:=by rw[br0,←true_beta_jet];simpa only[iteratedDeriv_zero,real_characteristic,Complex.ofReal_re]
 have one:br 1 s= -jetMoment true 1 s:=by rw[br1,first_real,Complex.ofReal_re]
 have prod:D^1*((|s| *D)^(2*128+2)/(((2*128+2).factorial:ℕ):ℝ))≤1/(Q300:ℝ):=by
  apply le_trans _ bound;exact mul_le_of_le_one_left (by positivity) (by norm_num[D])
 change (padOne _).Holds Q300 (br 0 s) ∧ (negB (padOne _)).Holds Q300 (br 1 s)
 rw[zero,one]; exact ⟨padOne_sound qp e.2.1 (x0.trans bound),negB_sound (padOne_sound qp e.2.2 (x1.trans prod))⟩
#print axioms two_seeds
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
