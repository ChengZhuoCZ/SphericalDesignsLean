import SphericalDesigns.Box954.AllPhysical
import SphericalDesigns.Box954.LatitudeGiven
import SphericalDesigns.Box954.JoinedSphere
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Set Transition.Geom Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1300000
theorem latitude_fixed(a b:Fin 504→ℝ)(V:(q:chartCell)→(j:Fin 504)→LocalDirections j)
 (batch:∀q,(∑j:Fin 504,(V q j).energy)≤(85/1000:ℝ)^2)
 (az:∀j i,Continuous (fun q=>(V q j).an i))(ax:∀j i,Continuous (fun q=>(V q j).ae i))
 (bz:∀j i,Continuous (fun q=>(V q j).bn i))(bx:∀j i,Continuous (fun q=>(V q j).be i)):
 let P:chartCell → (j:Fin 504)→AtSite j:=fun q j=>canonSite q a b j (V q j)
 ∃D:FixedData,∃q:chartCell,∃u:Node→ℝ,trueOperator 4 u=AtSite.exteriorNL (P q) ∧
 (∀c j, AtSite.coordOut (P q) D u c j=q.val c j) ∧
 ∀s,AtSite.physicalOut (P q) D u false (loc s 0)=AtSite.polarValue (P q) s:=
 latitude_fixed_of_guards GuardTable.checked a b V batch az ax bz bx
#print axioms latitude_fixed
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
