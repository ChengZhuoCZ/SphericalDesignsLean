import SphericalDesigns.EllipseOrderDecay
import SphericalDesigns.RationalEllipseRate
import SphericalDesigns.MeasuredColumns
namespace SphericalDesigns.Polar
open Finset Real
noncomputable section
theorem measured_sq(j k:ℕ)(θ φ:ℝ):
 ‖measuredMode (j+1) k (latlon θ φ)‖^2=
 2*(actualWave (j+1) k (sin θ) (cos θ))^2/((((j+1:ℕ):ℝ)+k)*(((j+1:ℕ):ℝ)+k+1)):=by
 have hp:‖phase (j+1) φ‖=1:=by
  unfold phase;convert Complex.norm_exp_ofReal_mul_I (((j+1:ℕ):ℝ)*φ) using 1 <;>push_cast <;>ring
 rw[measured_latlon,norm_mul,hp,mul_one,Complex.norm_real,Real.norm_eq_abs,sq_abs]
 simp only [realModeNorm,Nat.succ_ne_zero,if_false,mul_pow,Real.sq_sqrt (by norm_num:0≤(2:ℝ)),
  radialCol,eigInv,div_pow,one_pow]
 rw[Real.sq_sqrt (by positivity)]
 ring
/-- An actual longitude-independent vector of normalized, measured sphere
features. The cone assumption will only be used on genuinely resonant rings. -/
theorem measured_lane_power (L j:ℕ)(Lp:0<L)(θ φ:ℝ)
 (cap:(7/5:ℝ)*L*|sin θ|≤((j+1:ℕ):ℝ)):
 (∑l∈Ico (j+1) L,‖measuredMode (j+1) (l-(j+1)) (latlon θ φ)‖^2)
 ≤ 2*(2/((j:ℝ)+1)*(18/25)^(j+1)):=by
 let Q:=fun (l:ℕ)=>actualWave (j+1) (l-(j+1)) (sin θ) (cos θ)
 have c(l:ℕ)(hl:l∈Ico (j+1) L):Q l^2≤(2*(l:ℝ)+1)*((l:ℝ)/L*(18/25))^(j+1):=by
  have hj:=(mem_Ico.mp hl).1;have hh:=(mem_Ico.mp hl).2
  obtain ⟨n,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (show l≠0 by omega)
  have h:=cone_decay (n:=n) (j:=j) (L:=L) (by omega) (by omega) θ (by norm_num:0<(7/5:ℝ))
   (by norm_num:1≤(12/5:ℝ)) (by norm_num) cap
  dsimp[Q];rw[show n+1-(j+1)=n-j by omega]
  apply h.trans;apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply pow_le_pow_left₀ (by positivity)
  exact mul_le_mul_of_nonneg_left (rate720 (u:=7/5) le_rfl) (by positivity)
 have base:=fixed_mode_cap Lp (18/25) (by norm_num) Q c
 calc _ = 2*(∑l∈Ico (j+1) L,Q l^2/((l:ℝ)*(l+1))):=by
       rw[mul_sum];apply sum_congr rfl;intro l hl
       have add:j+1+(l-(j+1))=l:=by have h:=(mem_Ico.mp hl).1;omega
       have ac:((j+1:ℕ):ℝ)+((l-(j+1):ℕ):ℝ)=(l:ℝ):=by exact_mod_cast add
       rw[measured_sq,ac];dsimp[Q];ring
      _≤_:=mul_le_mul_of_nonneg_left base (by norm_num)
#print axioms measured_lane_power
end
end SphericalDesigns.Polar
