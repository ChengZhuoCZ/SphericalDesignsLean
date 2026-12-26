import SphericalDesigns.Box954.PhysicalSourceValues
import SphericalDesigns.Box954.CancelledNonlinearity
import SphericalDesigns.LatitudeProjectedAssembly
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1250000
set_option maxRecDepth 12000
/-- A fixed point of the *actual* latitude reconstruction, with the two
real pole repair coefficients, gives each true tested cosine. -/
theorem fixed_cosines (q:chartCell)(V:(j:Fin 504)→LocalDirections j)(D:FixedData)(v:Node→ℝ)
 (total:(∑j:Fin 504,(V j).energy)≤(85/1000:ℝ)^2)
 (fixed: let P:(j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
  ; trueOperator 4 v=exteriorNL P ∧ ∀c j,coordOut P D v c j=q.val c j)
 {k:ℤ}(band:-953≤k∧k≤953):
 realCloud q V k=954^2*(∫p:SphericalDesigns.Sphere2, Real.cos ((k:ℝ)*Real.arccos (SphericalDesigns.coordinate 2 p)) ∂SphericalDesigns.normalizedArea):=by
 let P:(j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
 have energ:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2:=by simpa only[P,canonical_energy] using total
 have Hx:∀j,coordOut P D v true j=(P j).X:=fixed.2 true
 have Hy:∀j,coordOut P D v false j=(P j).Y:=fixed.2 false
 have nb:-953≤ -k∧ -k≤953:=by omega
 have forward (h:ℤ)(bd:-953≤h∧h≤953):
    realCloud q V h=resting h siteMass+physObs h (physicalOut P D v)-(rawObservation h (actualNL P)).re:=by
  have e:=congrArg Complex.re (true_frequency_cancellation q V total bd)
  dsimp only at e
  rw[Complex.sub_re,actual_cos_sum,real_linear_test P D v Hx Hy h] at e
  rw[stage_eq,mul_comm (I*(((h:ℝ)/954:ℝ):ℂ)) (stage h 0)] at e
  exact e
 have plus:=forward k band
 have minus:=forward (-k) nb
 rw[realCloud_even,resting_even,observable_even] at minus
 let w:ℝ:=(-1:ℝ)^k
 have m:=actual_readback trueMass mass_cyclic D.massSol D.mass_eq band
 have d:=actual_readback polarGridField polar_cyclic D.defectSol D.defect_eq band
 have n:=actual_readback (actualNL P) (nonlinear_cyclic P energ) v fixed.1 band
 have a:=actual_readback anchorGridField anchor_cyclic D.nullSol D.null_eq band
 rw[true_polar band,true_polar nb] at d
 rw[anchor_zero band,anchor_zero nb,Complex.zero_re,zero_add] at a
 have z0:physObs k (northPulse D.nullSol)=0:=by change physObs k (channel anchorGridField D.nullSol)=0;linarith only[a]
 have massEq:channel trueMass D.massSol=massField D.massSol:=by funext c j; rfl
 have defEq:channel polarGridField D.defectSol=defectField D.defectSol:=by funext c j;rfl
 rw[massEq] at m;rw[defEq] at d
 have form:=phys_nonlinear k P D v
 rw[z0,zero_mul,mul_zero,zero_mul,add_zero,add_zero] at form
 change _=physObs k (fun c j=>basicField c j D.massSol D.defectSol)+physObs k (channel (actualNL P) v) at form
 rw[basic_observable] at form
 have agg:2*physObs k (physicalOut P D v)=
   (rawObservation k trueMass).re+(rawObservation (-k) trueMass).re+
   (1+w)*((polarAction k).re+(polarAction (-k)).re)+2*physObs k secField+
   (rawObservation k (actualNL P)).re+(rawObservation (-k) (actualNL P)).re:=by
  dsimp only[w];linear_combination (norm:=ring) 2*form + m + (1+(-1:ℝ)^k)*d + n
 have nom(h:ℤ)(bd:-953≤h∧h≤953):
    resting h (fun j=>ideal j.val)+physObs h secField+(1+(-1:ℝ)^h)*(polarAction h).re=
    954^2*(∫p:SphericalDesigns.Sphere2, Real.cos ((h:ℝ)*Real.arccos (SphericalDesigns.coordinate 2 p)) ∂SphericalDesigns.normalizedArea):=by
  rw[true_prelim];linear_combination (norm:=ring) nominal_plus_poles bd
 have pn:=nom k band
 have mn:=nom (-k) nb
 rw[resting_even,observable_even] at mn
 have parity:(-1:ℝ)^(-k)=(-1:ℝ)^k:=by
  by_cases E:Even k
  · rw[E.neg.neg_one_zpow,E.neg_one_zpow]
  · have O:=Int.not_even_iff_odd.mp E
    rw[O.neg.neg_one_zpow,O.neg_one_zpow]
 simp only[parity,Int.cast_neg,neg_mul,Real.cos_neg] at mn
 have mm:=rounding_real nb; rw[resting_even,resting_even] at mm
 apply ProjectedAlgebra.cancel plus minus agg (rounding_real band) mm _ pn
 change (1+(-1:ℝ)^k)*_=2*(1+(-1:ℝ)^k)*_
 linear_combination (norm:=ring) mn-pn
#print axioms fixed_cosines
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
