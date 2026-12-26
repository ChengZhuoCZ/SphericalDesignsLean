import SphericalDesigns.Box954.CyclicSources
import SphericalDesigns.Box954.FieldObservable
import SphericalDesigns.SourceSolve954.InteriorTransfer
import SphericalDesigns.LatitudeRealProjection
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 850000
def channel(f:Bool→ℤ→ℂ)(v:Node→ℝ)(s:Bool)(j:Fin 504):ℝ:=(f s j.val).re+(body s j.val v).re
def rawObservation(k:ℤ)(f:Bool→ℤ→ℂ):ℂ:=
 stage k 0*(I*(((k:ℝ)/954:ℝ):ℂ))*linFrequency (1/2) ((k:ℝ)/954)
  (read954 (center954 k) (cyclic f true)) (read954 (center954 k) (cyclic f false))
lemma stage_angle(k:ℤ)(j:ℕ):
 stage k (j:ℝ)=Complex.exp (I*(((k:ℝ)*physicalAngle (j:ℤ):ℝ):ℂ)):=by
 unfold stage physicalAngle pitch954;congr 2;push_cast;ring
lemma obs_local(k:ℤ)(j:Fin 504)(X Y:ℝ):
 obs k (j.val:ZMod 1009) X Y=(Complex.exp (I*(((k:ℝ)*physicalAngle (j.val:ℤ):ℝ):ℂ))*
   (I*(((k:ℝ)/954:ℝ):ℂ)*linFrequency (1/2) ((k:ℝ)/954) (X:ℂ) (Y:ℂ))).re:=by
 unfold obs;rw[grid_at_nat,stage_angle,mul_assoc]
lemma reProject(k:ℤ)(z:ZMod 1009)(X Y:ℂ):
 2*obs k z (X.re:ℂ) (Y.re:ℂ)=obs k z X Y+obs (-k) z X Y:=by
 let θ:ℝ:=pitch954*((z.val:ℝ)+3/4)
 have s (h:ℤ)(A B:ℂ): obs h z A B=(momentRead (1/2) θ ((h:ℝ)/954) A B).re:=by
  unfold obs
  rw[grid_at_val]
  rfl
 rw[s,s,s,Int.cast_neg,neg_div];exact real_projection ..
/-- Actual removal of all 505 folded sites and exact projection of complex
source coefficients onto their real physical components. Usable even at
odd aliases with no componentwise reality assumptions. -/
theorem actual_readback (f:Bool→ℤ→ℂ)(per:isCyclic f)(v:Node→ℝ)(sol:trueOperator 4 v=exteriorOf f)
 {k:ℤ}(band:-953≤k∧k≤953):
 2*physObs k (channel f v)=(rawObservation k f).re+(rawObservation (-k) f).re:=by
 have e:=true_replacement (cyclic f) v (grid_sol f per v sol) band
 have inn:physObs k (channel f v)=(∑z:ZMod 1009,obs k z (((cyclic f true z).re):ℂ) (((cyclic f false z).re):ℂ)):=by
  rw[←e];unfold physObs;apply sum_congr rfl;intro j _
  rw[obs_local]
  have z:(j.val:ZMod 1009).val=j.val:=ZMod.val_natCast_of_lt (by omega)
  simp only[cyclic,z,channel]
 rw[inn,Finset.mul_sum];simp_rw[reProject,Finset.sum_add_distrib]
 rw[grid_observable k band,grid_observable (-k) (by omega)];rfl
#print axioms actual_readback
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
