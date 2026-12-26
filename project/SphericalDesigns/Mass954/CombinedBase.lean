import SphericalDesigns.Mass954.FieldDefs
import SphericalDesigns.SourceSolve954.DefectSolve
import SphericalDesigns.SourceSolve954.MirroredBody
import SphericalDesigns.Mass954.FullForcing
import SphericalDesigns.Mass954.Secular
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex BoxFFT Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954 SourceSolve Full EndpointMatrix
noncomputable section
set_option maxRecDepth 65000
set_option maxHeartbeats 1100000
/-- This single-pole estimate is uniform in the physical row, before the
two independent defects are assembled. -/
def dcenter(s:Bool)(j:PhysicalSite):ℂ:=Polar954FFT.polarCenter s j+approximateBody s j (sol Pv)
lemma defect_profile : ∃v:Node→ℝ,trueOperator 4 v=wrappedDefect ∧ ∀s (j:PhysicalSite),
 ‖dfield s j+body s j v-dcenter s j‖≤556/10^9:=by
 obtain ⟨v,hv,e⟩:=true_defect_solve
 refine ⟨v,hv,fun s j=>?_⟩
 have b:=body_error s (j.val:ℤ) v (sol Pv) e ((north_norm_bound _).trans Ppeak)
 have d:=fullCoef s (j.val:ℤ) (by rw[abs_of_nonneg (by positivity)];omega)
 unfold dfield dcenter
 rw[show ∀a b c e:ℂ,a+b-(c+e)=(a-c)+(b-e) by intro a b c e;ring]
 exact (norm_add_le ..).trans ((add_le_add d b).trans (by norm_num))
def basicCenter(s:Bool)(j:PhysicalSite):ℝ:=
 (numMass s j+wholeBody s j proposal).re + (dcenter s j).re +
 poleSign s*(dcenter s (reflSite j)).re+(if s then secularNum j else 0)
/-- One actual signed forcing per site, for BOTH physical ends. There is
no assumption that the mass source itself reflects across the equator. -/
theorem joint_basic : ∃u v:Node→ℝ,trueOperator 4 u=extMass ∧ trueOperator 4 v=wrappedDefect ∧
 ∀s (j:PhysicalSite), |basicField s j u v-basicCenter s j|<14/10^6:=by
 obtain ⟨u,hu,me⟩:=actual_projected_mass
 obtain ⟨v,hv,pe⟩:=defect_profile
 refine ⟨u,v,hu,hv,fun s j=>?_⟩
 have M:= (Complex.abs_re_le_norm _).trans (me s j).le
 have A:=(Complex.abs_re_le_norm _).trans (pe s j)
 have B:=(Complex.abs_re_le_norm _).trans (pe s (reflSite j))
 have C:|secField s j-(if s then secularNum j else 0)|≤7/10^15:=by cases s <;>first | exact (secular_all j).le | norm_num[secField]
 have P:|poleSign s*((dfield s (reflSite j)+body s (reflSite j) v).re-(dcenter s (reflSite j)).re)|≤556/10^9:=by
  rw[abs_mul,show |poleSign s|=1 by cases s <;>norm_num[poleSign],one_mul];exact B
 simp only[Complex.sub_re] at M A P
 unfold basicField basicCenter;rw[abs_lt];rcases abs_le.mp M with ⟨ml,mu⟩;rcases abs_le.mp A with ⟨al,au⟩
 rcases abs_le.mp P with ⟨pl,pu⟩;rcases abs_le.mp C with ⟨cl,cu⟩
 constructor <;> linarith only[ml,mu,al,au,pl,pu,cl,cu]
#print axioms joint_basic
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
