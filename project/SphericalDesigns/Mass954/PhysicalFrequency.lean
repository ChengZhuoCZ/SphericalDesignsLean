import SphericalDesigns.Mass954.ExactMassRead
import SphericalDesigns.Mass954.AbelIdentity
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex Finset Kernel BoxFFT
noncomputable section
set_option maxHeartbeats 700000
lemma mass_blend(s:Bool)(x:ℝ):
 Operator.blendF (massActual s 4) x=
 component s (kernelPair (1009/954) x (massSource (1009/954) (Transition.Geom.spacing 4))):=by
 unfold Operator.blendF massActual kernelPair;cases s <;>rfl
/-- Exact all-band K0 compensation supplied by the *actual* 1009-period
convolution; each residual enters at the site preceding its increment. -/
theorem full_mass_symbol{k:ℤ}(band:-953≤k ∧ k≤953):
 let u:ℝ:=(k:ℝ)/954
 linFrequency (1/2) u (read954 (center954 k) (fun j=>trueMass true j.val))
       (read954 (center954 k) (fun j=>trueMass false j.val))=
 massSource (1009/954) (Transition.Geom.spacing 4) u*residualRead (center954 k):=by
 dsimp only
 have h:=centered954 band
 have e:(k:ℝ)/954=(1009/954)*((center954 k:ℝ)/1009+(coset954 k:ℝ)):=by
  have t: (k:ℝ)=(center954 k:ℝ)+1009*(coset954 k:ℝ):=by exact_mod_cast h.2.2
  linarith only[t]
 have d:Real.sin ((1009/954)/2)≠0:=by
  have p:(1/2:ℝ)<Real.sin ((1009/954)/2):=(Operator.true_parameters 4).2.2.1
  linarith
 have hu:|(k:ℝ)/954|≤1:=by
  rw[abs_le];have a:(-953:ℝ)≤(k:ℝ):=by exact_mod_cast band.1
  have b:(k:ℝ)≤953:=by exact_mod_cast band.2
  constructor <;>linarith
 have H:=every_alias (by norm_num : (1:ℝ)<(1009/954)*(1-1/20)) d (bounded_center band)
   (massSource (1009/954) (Transition.Geom.spacing 4)) (coset954 k) (e ▸ hu)
 dsimp only at H
 rw[←e] at H
 rw[mass_read _ band,mass_read _ band,mass_blend,mass_blend,←H]
 simp only[component,ite_true,Bool.false_eq_true,ite_false,linFrequency];ring
#print axioms full_mass_symbol
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
