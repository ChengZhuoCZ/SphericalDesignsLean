import SphericalDesigns.SourceSolve954.MirroredBody
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Full Finset PoleNormalization
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 22000
/-- This is the physically reflected pulse on the full 1009-grid, whose
periodization is precisely evaluation at 503−j, not at 504−j. -/
def southBase(c:Bool)(j:ℤ):ℂ:=(poleSign c:ℂ)*Operator.sourcePeriod (taggedPulse c) 1009 (503-j)
def southExt(i:Node):ℝ:=sgn i*(southBase (sector i) (negbin i)).re
def southRow(c:Bool)(j:PhysicalSite)(u:Node→ℝ):ℝ:=(southBase c j).re+(body c j u).re
def physRow(c:Bool)(j:PhysicalSite)(u:Node→ℝ):ℝ:=(Operator.sourcePeriod (taggedPulse c) 1009 j).re+(body c j u).re
lemma negbin_partner(i:Node):1009 ∣ (503-negbin i)-negbin (other i):=by
 have h:=negbin_congr i;have t:=negbin_congr (other i)
 rw[other_site,Nat.cast_sub (smax i)] at t
 obtain ⟨a,ha⟩:=h;obtain ⟨b,hb⟩:=t
 exact ⟨1-a-b,by push_cast at *;linarith only[ha,hb]⟩
lemma period_match (f:ℤ→ℂ){r v:ℤ}(e:1009∣r-v):Operator.sourcePeriod f 1009 r=Operator.sourcePeriod f 1009 v:=by
 unfold Operator.sourcePeriod;apply tsum_congr;intro k
 have d:(1009:ℤ)∣k-r ↔(1009:ℤ)∣k-v:=by
  constructor
  · intro h;convert dvd_add h e using 1 <;>ring
  · intro h;convert dvd_sub h e using 1 <;>ring
 by_cases h:(1009:ℤ)∣k-r <;>simp[h,d.mp,d.mpr] <;> aesop
theorem genuine_south:southExt=mirror wrappedPulse:=by
 funext i;unfold southExt mirror wrappedPulse southBase orient
 rw[other_sector,←period_match _ (negbin_partner i)]
 simp only[Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]
 calc
  _=(sgn i*(poleSign (sector i)*(Operator.sourcePeriod (taggedPulse (sector i)) 1009 (503-negbin i)).re))*(sgn (other i)*sgn (other i)):=by rw[ss];ring
  _ = _:=by ring
theorem south_to_north(c:Bool)(j:PhysicalSite)(u:Node→ℝ):
 southRow c j (mirror u)=poleSign c*physRow c (reflSite j) u:=by
 have h:((reflSite j).val:ℤ)=503-(j.val:ℤ):=by unfold reflSite;rw[ Nat.cast_sub (show j.val≤503 by omega)];rfl
 unfold southRow physRow southBase;rw[h]
 have b:=flip_body c (503-(j.val:ℤ)) u
 rw[show 503-(503-(j.val:ℤ))=(j.val:ℤ) by ring] at b
 rw[b];simp only[Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero];ring
/-- Independent, correctly reflected Y constraints for the TRUE 504
physical sites and the 505 distinct exterior sites. No lower bound or
symmetry of the uncorrected input or of its endpoint data is a premise. -/
theorem true_two_endpoints:
 ∃u v:Node→ℝ,trueOperator 4 u=wrappedPulse ∧ trueOperator 4 v=southExt ∧
 let d:=physRow false 0 u;let b:=physRow false 503 u
 1087/10^6<d ∧ |b|≤45/10^8 ∧ southRow false 0 v=b ∧ southRow false 503 v=d ∧
 ∀p q l r:ℝ,
 p+patch d b (physRow false 0 u) (southRow false 0 v) (l-p) (r-q)=l ∧
 q+patch d b (physRow false 503 u) (southRow false 503 v) (l-p) (r-q)=r:=by
 obtain ⟨u,hu,hd,hb⟩:=physical_diagonal
 have f:(reflSite (0:PhysicalSite))=503:=rfl
 have g:(reflSite (503:PhysicalSite))=0:=rfl
 have right:southRow false 0 (mirror u)=physRow false 503 u:=by rw[south_to_north,f];simp[poleSign]
 have left:southRow false 503 (mirror u)=physRow false 0 u:=by rw[south_to_north,g];simp[poleSign]
 have zn:|physRow false 503 u| < |physRow false 0 u|:=by
  change |(resultNull 503 u).re| < |(resultNull 0 u).re|
  exact (hb.trans_lt (by linarith only[hd])).trans_le (le_abs_self _)
 refine ⟨u,mirror u,hu,?_,hd,hb,right,left,?_⟩
 · rw[operator_commutes,hu,genuine_south]
 · intro p q l r;rw[left,right];exact anchor_consistency zn p q l r
#print axioms true_two_endpoints
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
