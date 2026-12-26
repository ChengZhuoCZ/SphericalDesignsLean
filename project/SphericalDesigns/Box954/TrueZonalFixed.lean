import SphericalDesigns.Box954.ActualFixedObservable
import SphericalDesigns.Box954.LatitudeFixed
import SphericalDesigns.Box954.ZonalGiven
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Kernel.Characteristic.Direct954 SourceSolve SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1250000
/-- Latitude theorem for the corrected 954 box.  It is NOT yet the
t=953 spherical design theorem: the m≠0 modes have a coupled motion
equation, for which a joint Brouwer fixed point is required. -/
theorem all_zonal_original(V:(q:chartCell)→(j:Fin 504)→LocalDirections j)
 (budget:∀q,(∑j:Fin 504,(V q j).energy)≤(85/1000:ℝ)^2)
 (az:∀j i,Continuous (fun q=>(V q j).an i))(ax:∀j i,Continuous (fun q=>(V q j).ae i))
 (bz:∀j i,Continuous (fun q=>(V q j).bn i))(bx:∀j i,Continuous (fun q=>(V q j).be i)):
 ∃q:chartCell, let nodes:=fun i:Fin (954^2)=>actualPoint q (V q) (numberedVertex i)
  ; Function.Injective nodes ∧ ∀l:ℕ,0<l→l≤953→harmonicResidual nodes 0 l=0:=
 all_zonal_of_guards GuardTable.checked V budget az ax bz bx
#print axioms all_zonal_original
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
