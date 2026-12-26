import SphericalDesigns.Box954.ReadPhysical
import SphericalDesigns.Box954.SourceObservable
import SphericalDesigns.Box954.PhysicalNominal
import SphericalDesigns.Mass954.CancelRounding
import SphericalDesigns.SourceSolve954.GenuineSourceModes
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 700000
lemma stage_eq(k:ℤ):phase0 k=stage k 0:=by
 unfold phase0 stage chartBase pitch954;congr 1;push_cast;norm_num;ring
lemma grid0_polar(k:ℤ):stage k 0=Complex.exp (3*I*(π:ℂ)*((k:ℂ)/1009)/2):=by
 unfold stage pitch954;congr 1;push_cast;ring
theorem anchor_zero{k:ℤ}(band:-953≤k∧k≤953):rawObservation k anchorGridField=0:=by
 change stage k 0*_*linFrequency _ _ _ _=0
 unfold cyclic anchorGridField
 rw[actual_anchor_null band,mul_zero]
theorem true_polar{k:ℤ}(band:-953≤k∧k≤953):
 rawObservation k polarGridField=polarAction k:=by
 change stage k 0*_*linFrequency _ _ _ _=polarAction k
 unfold cyclic polarGridField
 rw[actual_polar_source band,grid0_polar];unfold polarAction PolarSinc.H954;ring
lemma phase_chi(k:ℤ)(band:-953≤k∧k≤953)(j:Fin 504):
 angleStage k j=stage k 0*chi954 (center954 k) (j.val:ZMod 1009):=by
 rw[←actual_phase,global_phase,stage_eq,char_full band]
theorem rounding_real{k:ℤ}(band:-953≤k∧k≤953):
 resting k siteMass+(rawObservation k trueMass).re=resting k (fun j=>ideal j.val):=by
 let u:ℝ:=(k:ℝ)/954
 let c:=center954 k
 let z:=stage k 0
 let L:=linFrequency (1/2) u (read954 c (cyclic trueMass true)) (read954 c (cyclic trueMass false))
 have h:=actual_rounding_cancels band
 change (∑j:Fin 504,chi954 c (j.val:ZMod 1009)*((mass j.val:ℂ)-(ideal j.val:ℂ)))*(Real.cos (u/2):ℂ)+I*(u:ℂ)*L=0 at h
 have split:(∑j:Fin 504,angleStage k j*((siteMass j:ℂ)*(Real.cos (u/2):ℂ)))-
    (∑j:Fin 504,angleStage k j*((ideal j.val:ℂ)*(Real.cos (u/2):ℂ)))=
     z*((∑j:Fin 504,chi954 c (j.val:ZMod 1009)*((mass j.val:ℂ)-(ideal j.val:ℂ)))*(Real.cos (u/2):ℂ)):=by
  rw[←sum_sub_distrib,Finset.sum_mul,Finset.mul_sum]
  apply sum_congr rfl;intro j _
  rw[phase_chi k band];unfold siteMass;dsimp only[z,c];push_cast;ring
 have eq:(∑j:Fin 504,angleStage k j*((siteMass j:ℂ)*(Real.cos (u/2):ℂ)))+z*(I*(u:ℂ))*L=
  ∑j:Fin 504,angleStage k j*((ideal j.val:ℂ)*(Real.cos (u/2):ℂ)):=by
  linear_combination (norm:=ring) split + z*h
 change _ + (z*(I*(u:ℂ))*L).re=_
 exact (Complex.add_re ..).symm.trans (congrArg Complex.re eq)
#print axioms rounding_real
#print axioms true_polar
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
