import SphericalDesigns.WindTail.ComplexGradient
import SphericalDesigns.WindTail.Contour
namespace SphericalDesigns.Mask.Tail
open Real Finset SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 850000
def modePoint{m k:ℕ}(L:ℕ)(θ:ℝ)(w:Fin (k+1)→ℂ):ℝ:=
 (Complex.normSq (weightedWave w (fun i=>northCol (m+1) i θ))+
  Complex.normSq (weightedWave w (fun i=>eastCol (m+1) i θ)))/(L:ℝ)^2
def nativeEnergy(m k:ℕ)(w:Fin (k+1)→ℂ):ℝ:=∫x:ℝ in -1..1,complexDensity m k w x
theorem enPos(m k:ℕ)(w:Fin (k+1)→ℂ):0≤nativeEnergy m k w:=by
 rw[nativeEnergy,mixed_orthogonality];exact mul_nonneg (by norm_num) (sum_nonneg fun i _=>Complex.normSq_nonneg _)
theorem actual_near {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ){θ:ℝ}
 (hs:sin θ≠0)(cone:(287/250:ℝ)*L*|sin θ|≤ ↑(m+1)):
 ((m+1:ℕ):ℝ)^2*modePoint (m:=m) L θ w≤(27/10^8)*nativeEnergy m k w:=by
 apply near_cap high (enPos m k w)
 exact equation_eight (by omega) top w (by norm_num) (Real.log_nonneg (by norm_num:1≤(171/100:ℝ))) hs cone
#print axioms actual_near
theorem actual_far {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ){θ:ℝ}
 (hs:sin θ≠0)(cone:(119/100:ℝ)*L*|sin θ|≤ ↑(m+1)):
 ((m+1:ℕ):ℝ)^4*modePoint (m:=m) L θ w≤(3/10^7)*nativeEnergy m k w:=by
 apply far_cap high (enPos m k w)
 exact equation_eight (by omega) top w (by norm_num) (Real.log_nonneg (by norm_num:1≤(46/25:ℝ))) hs cone
#print axioms actual_far
theorem actual_trans {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ){θ:ℝ}
 (hs:sin θ≠0)(cone:(6/5:ℝ)*L*|sin θ|≤ ↑(m+1)):
 ((m+1:ℕ):ℝ)^2*modePoint (m:=m) L θ w≤(19/10^14)*nativeEnergy m k w:=by
 apply trans_cap high (enPos m k w)
 exact equation_eight (by omega) top w (by norm_num) (Real.log_nonneg (by norm_num:1≤(93/50:ℝ))) hs cone
#print axioms actual_trans
end
end SphericalDesigns.Mask.Tail
