import SphericalDesigns.Mass954.CombinedBase
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex BoxFFT Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954 SourceSolve Full EndpointMatrix
noncomputable section
set_option maxHeartbeats 1100000
/-- The serialized mass uses the rounded cyclic bin, not the unrounded
complex convolution. These two numbers are not definitionally equal. -/
def roundedBasic(s:Bool)(j:PhysicalSite):ℝ:=
 (inWord s j:ℝ)/10^12+(wholeBody s j proposal).re+(dcenter s j).re+
 poleSign s*(dcenter s (reflSite j)).re+(if s then secularNum j else 0)
theorem joint_rounded_basic : ∃u v:Node→ℝ,trueOperator 4 u=extMass ∧ trueOperator 4 v=wrappedDefect ∧
 ∀s (j:PhysicalSite), |basicField s j u v-roundedBasic s j|<14/10^6:=by
 obtain ⟨u,hu,me⟩:=actual_projected_mass
 obtain ⟨v,hv,pe⟩:=defect_profile
 refine ⟨u,v,hu,hv,fun s j=>?_⟩
 have M:= (Complex.abs_re_le_norm _).trans (me s j).le
 have A:=(Complex.abs_re_le_norm _).trans (pe s j)
 have B:=(Complex.abs_re_le_norm _).trans (pe s (reflSite j))
 have C:|secField s j-(if s then secularNum j else 0)|≤7/10^15:=by cases s <;>first | exact (secular_all j).le | norm_num[secField]
 have P:|poleSign s*((dfield s (reflSite j)+body s (reflSite j) v).re-(dcenter s (reflSite j)).re)|≤556/10^9:=by
  rw[abs_mul,show |poleSign s|=1 by cases s <;>norm_num[poleSign],one_mul];exact B
 simp only[Complex.sub_re,Complex.add_re] at M A P
 have am:=Complex.abs_re_le_norm (trueMass s j-numMass s j)
 have om:|(trueMass s j).re-(numMass s j).re|≤71/10^9:=by
   simpa only[Complex.sub_re] using am.trans (baseline_mass s j).le
 have im:= (rounded_forcing s (j.val:ℤ)).le
 rcases abs_le.mp om with ⟨om1,om2⟩;rcases abs_le.mp im with ⟨im1,im2⟩
 unfold basicField roundedBasic;rw[abs_lt];rcases abs_le.mp M with ⟨ml,mu⟩;rcases abs_le.mp A with ⟨al,au⟩
 rcases abs_le.mp P with ⟨pl,pu⟩;rcases abs_le.mp C with ⟨cl,cu⟩
 simp only[Complex.add_re] at *;constructor <;> linarith only[ml,mu,al,au,pl,pu,cl,cu,om1,om2,im1,im2]
#print axioms joint_rounded_basic
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
