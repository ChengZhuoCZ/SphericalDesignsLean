import SphericalDesigns.Box954.ActualFixedObservable
import SphericalDesigns.Box954.CanonicalVertices
import SphericalDesigns.LatitudeCosineExact
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Kernel.Characteristic.Direct954 SourceSolve Full SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1250000
theorem actual_zonal_at_fixed(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(D:FixedData)(v:Node→ℝ)
 (budget:(∑j:Fin 504,(V j).energy)≤(85/1000:ℝ)^2)
 (h: let P:(j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
   ; trueOperator 4 v=AtSite.exteriorNL P ∧ ∀ c j,AtSite.coordOut P D v c j=q.val c j):
 ∀l:ℕ,0<l→l≤953→harmonicResidual (fun i:Fin (954^2)=>actualPoint q V (numberedVertex i)) 0 l=0:=by
 let nodes:=fun i:Fin (954^2)=>actualPoint q V (numberedVertex i)
 apply zonal_of_cosines (n:=954^2) (t:=953) nodes _ (by decide)
 intro k hk
 have bound: (-953:ℤ)≤k ∧ k≤953:=by omega
 have H:=AtSite.fixed_cosines q V D v budget h bound
 unfold AtSite.realCloud at H
 change (∑i:Fin (954^2),Real.cos ((k:ℝ)*Real.arccos ((actualPoint q V (numberedVertex i)).val 2)))=
   ((954^2:ℕ):ℝ)*_
 rw[Equiv.sum_comp numberedVertex (fun i:CloudVertex=>Real.cos ((k:ℝ)*Real.arccos ((actualPoint q V i).val 2)))];push_cast;norm_num at H;exact H
#print axioms actual_zonal_at_fixed
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
