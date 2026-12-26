import SphericalDesigns.Box954.ActualYoungRule
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset FiniteBand Staggered
noncomputable section
set_option maxHeartbeats 600000
theorem alias_abs {N r:ℕ}(hn:0<N)(hr:r≤N)(u:Fin 953⊕Fin 953)(b:u∈signedBin N r):
 |aliasIx N r u|≤954:=by
 have e:=alias_identity b
 have hp:=band_pos u
 have hN:0<(N:ℤ):=by exact_mod_cast hn
 have hr':(r:ℤ)≤N:=by exact_mod_cast hr
 have t:=abs_sub (positions u) (r:ℤ)
 rw[show positions u-r=aliasIx N r u*N by linarith only[e],abs_mul,abs_of_pos hN,abs_of_nonneg (by positivity:0≤(r:ℤ))] at t
 by_contra! no
 have h:955*(N:ℤ)≤|aliasIx N r u| * N:=mul_le_mul_of_nonneg_right (by omega) hN.le
 omega
private lemma largest_lower{b c n:ℝ}(b0:0≤b)(c1:c≤100)(n0:0≤n)(n1:n≤100)
  (w k:ℤ)(hk:|k|≤954):-(10^9:ℝ)≤largest b c n w k:=by
 have ka:|(k:ℝ)|≤954:=by rw[←Int.cast_abs];exact_mod_cast hk
 have p: (|(k:ℝ)|-1)^2≤954^2:=by
  have e:|(|(k:ℝ)|-1)|≤954:=abs_le.mpr ⟨by linarith [abs_nonneg (k:ℝ)],by linarith⟩
  simpa only[sq_abs] using (sq_le_sq₀ (abs_nonneg _) (by norm_num)).mpr e
 have bound:=mul_le_mul n1 p (sq_nonneg _) (by norm_num)
 unfold largest;split_ifs <;>linarith
private theorem near_lower(k:ℤ)(hk:|k|≤954):-(10^9:ℝ)≤nearest k:=by
 have ka:|(k:ℝ)|≤954:=by rw[←Int.cast_abs];exact_mod_cast hk
 have p: (|(k:ℝ)|-1)^2≤954^2:=by
  have e:|(|(k:ℝ)|-1)|≤954:=abs_le.mpr ⟨by linarith [abs_nonneg (k:ℝ)],by linarith⟩
  simpa only[sq_abs] using (sq_le_sq₀ (abs_nonneg _) (by norm_num)).mpr e
 unfold nearest;split_ifs <;>linarith
theorem plan_lower(d N r:ℕ)(dir chan:Bool)(k:ℤ)(hk:|k|≤954):
 -(10^9:ℝ)≤planned (rulePlan d N r dir) chan k:=by
 unfold rulePlan;split_ifs <;>simp only[planned] <;> first
 | apply largest_lower (by norm_num) (by norm_num) (by norm_num) (by norm_num) _ _ hk
 | exact near_lower k hk
 | norm_num
theorem physical_weights_bounded {N r:ℕ}(np:0<N)(hr:r≤N)(d:ℕ)(dir chan:Bool)(u:Fin 953⊕Fin 953)(b:u∈signedBin N r):
 -(10^9:ℝ)≤realWeights N r (rulePlan d N r dir) chan u:=by
 unfold realWeights;split
 · norm_num
 · exact plan_lower d N r dir chan _ (alias_abs np hr u b)
#print axioms physical_weights_bounded
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
