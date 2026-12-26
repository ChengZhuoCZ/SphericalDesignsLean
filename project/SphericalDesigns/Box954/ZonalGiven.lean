import SphericalDesigns.Box954.ActualFixedObservable
import SphericalDesigns.Box954.LatitudeGiven
import SphericalDesigns.Box954.ZonalAtFixed
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Kernel.Characteristic.Direct954 SourceSolve SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1250000
theorem all_zonal_of_guards(G:AtSite.readyGuards)(V:(q:chartCell)→(j:Fin 504)→LocalDirections j)
 (budget:∀q,(∑j:Fin 504,(V q j).energy)≤(85/1000:ℝ)^2)
 (az:∀j i,Continuous (fun q=>(V q j).an i))(ax:∀j i,Continuous (fun q=>(V q j).ae i))
 (bz:∀j i,Continuous (fun q=>(V q j).bn i))(bx:∀j i,Continuous (fun q=>(V q j).be i)):
 ∃q:chartCell, let nodes:=fun i:Fin (954^2)=>actualPoint q (V q) (numberedVertex i)
  ; Function.Injective nodes ∧ ∀l:ℕ,0<l→l≤953→harmonicResidual nodes 0 l=0:=by
 obtain ⟨D,q,v,sol,fix,_⟩:=latitude_fixed_of_guards G phaseA phaseB V budget az ax bz bx
 let nodes:=fun i:Fin (954^2)=>actualPoint q (V q) (numberedVertex i)
 refine ⟨q,actual_cloud_injective q (V q) (budget q),?_⟩
 exact actual_zonal_at_fixed q (V q) D v (budget q) ⟨sol,fix⟩
#print axioms all_zonal_of_guards
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
