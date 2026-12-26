import SphericalDesigns.Box954.PhysicalGiven
import SphericalDesigns.Box954.Guard.All
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.PoleNormalization Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full Transition.Geom
noncomputable section
set_option maxHeartbeats 1150000
theorem all_504 (P:(j:Fin 504)→AtSite j)(D:FixedData)(u:Node→ℝ)
 (sol:trueOperator 4 u=exteriorNL P)(sm:‖u‖≤295/100*(ext:ℝ))(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ∀j:Fin 504,(atRing (Tables.grid sourceIndex) (distIx j)).represented
     (coordOut P D u true j) (coordOut P D u false j):=
 all_504_from_guards GuardTable.checked P D u sol sm total
variable {T:Type*}[TopologicalSpace T]
theorem continuous_latitude_map (P:T→(j:Fin 504)→AtSite j)(H:FamilyCharts P)
 (total:∀x,(∑j:Fin 504,(P x j).E)≤(85/1000:ℝ)^2):
 ∃D:FixedData,∃u:T→Node→ℝ,Continuous u ∧
 (∀x,trueOperator 4 (u x)=exteriorNL (P x)) ∧
 (∀c j,Continuous (fun x=>coordOut (P x) D (u x) c j)) ∧
 (∀x (j:Fin 504),(atRing (Tables.grid sourceIndex) (distIx j)).represented
   (coordOut (P x) D (u x) true j) (coordOut (P x) D (u x) false j)) ∧
 ∀x s,physicalOut (P x) D (u x) false (loc s 0)=polarValue (P x) s:=map_from_guards GuardTable.checked P H total
#print axioms continuous_latitude_map
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
