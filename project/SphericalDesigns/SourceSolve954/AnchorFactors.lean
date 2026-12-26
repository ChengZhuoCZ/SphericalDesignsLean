import SphericalDesigns.SourceSolve954.AnchorRows
import SphericalDesigns.LatitudePoleNormalization
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex PoleNormalization
noncomputable section
set_option maxHeartbeats 850000
/-- Signed correction at an arbitrary output row.  The reference μ is not chosen
by the theorem and may be picked dyadically before interval validation. -/
theorem signed_recenter(d b x y μ:ℝ)(hn:|b| < |d|):
 direct d b x y-μ=((x-μ*d)-(y-μ*b)*(b/d))/(d-b*(b/d)):=by
 unfold direct
 have D:=den_ne hn
 rw[div_sub' D]
 congr 1;ring
/-- M=1009=2·504+1; indices 0,...,503 are physical. Index 504 is
an exterior label and must not be used as a physical endpoint. -/
theorem physical_diagonal:
 ∃u:Node→ℝ,Full.trueOperator 4 u=wrappedPulse ∧
 (1087/10^6:ℝ)<(resultNull 0 u).re ∧ |(resultNull 503 u).re|≤45/10^8:=by
 obtain ⟨v,hv,d,_⟩:=diagonal_nonzero
 obtain ⟨u,hu,e⟩:=null_full_solve
 obtain ⟨R,_,rt,_,_⟩:= Full.true50 4
 have equiv:u=v:=by
  have h:Full.trueOperator 4 u=Full.trueOperator 4 v:=hu.trans hv.symm
  have eq:=congrArg (fun x=>R x) h
  change (R*Full.trueOperator 4) u=(R*Full.trueOperator 4) v at eq
  rw[rt] at eq;exact eq
 refine ⟨u,hu,equiv.symm ▸ d,?_⟩
 have a:=anchor_away e false (503:Fin 505) (by decide)
 change |(Operator.sourcePeriod (taggedPulse false) 1009 503).re+(body false 503 u).re|≤_ at a
 exact a
theorem certified_anchor_interpolation:
 ∃u:Node→ℝ,Full.trueOperator 4 u=wrappedPulse ∧
 ∀X₀ X₁ target₀ target₁:ℝ,
 let d:=(resultNull 0 u).re
 let b:=(resultNull 503 u).re
 X₀+patch d b d b (target₀-X₀) (target₁-X₁)=target₀ ∧
 X₁+patch d b b d (target₀-X₀) (target₁-X₁)=target₁:=by
 obtain ⟨u,hu,hd,hb⟩:=physical_diagonal
 refine ⟨u,hu,?_⟩;intro X₀ X₁ t₀ t₁;apply anchor_consistency
 exact (hb.trans_lt (by linarith only[hd])).trans_le (le_abs_self _)
theorem repair_estimate {d b x y μ er es:ℝ}
 (hd:1087/10^6<d)(hb:|b|<45/10^8)(ex:|x-μ*d|≤er)(ey:|y-μ*b|≤es):
 |direct d b x y-μ|≤922*(er+es*415/10^6):=by
 have dpos:0<d:=by linarith
 have small:|b| < |d|:=by rw[abs_of_pos dpos];linarith
 have ratio:|b/d|≤415/10^6:=by
  rw[abs_div,abs_of_pos dpos,div_le_iff₀ dpos];linarith
 have product:|b*(b/d)|≤(45/10^8)*(415/10^6):=by
  rw[abs_mul];exact mul_le_mul hb.le ratio (abs_nonneg _) (by norm_num)
 have den:1/922≤d-b*(b/d):=by linarith [le_abs_self (b*(b/d))]
 have den0:0<d-b*(b/d):=by linarith
 have ner:0≤er:=(abs_nonneg _).trans ex
 have nes:0≤es:=(abs_nonneg _).trans ey
 rw[signed_recenter _ _ _ _ _ small,abs_div,abs_of_pos den0,div_le_iff₀ den0]
 have num:=abs_sub (x-μ*d) ((y-μ*b)*(b/d))
 rw[abs_mul] at num
 have w:=mul_le_mul ey ratio (abs_nonneg _) nes
 have n:0≤(er+es*415/10^6):=by positivity
 have a:=mul_le_mul_of_nonneg_left den (show 0≤922*(er+es*415/10^6) by positivity)
 linarith only[num,ex,w,a]
#print axioms certified_anchor_interpolation
#print axioms repair_estimate
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
