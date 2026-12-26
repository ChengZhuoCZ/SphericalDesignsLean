import SphericalDesigns.Box954.PhysicalAssembly
import SphericalDesigns.Box954.FixedDataExistence
import SphericalDesigns.Box954.Ports.Propagate
import SphericalDesigns.Box954.BoxAssembly
import SphericalDesigns.Box954.PhysicalVelocityMap
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.PoleNormalization Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full Transition.Geom
noncomputable section
set_option maxHeartbeats 1150000
def readyGuards : Prop :=∀r:Fin 116,∃a:FastDual.RawRow, GuardTable.Safe r.val a
theorem all_504_from_guards (G:readyGuards) (P:(j:Fin 504)→AtSite j)(D:FixedData)(u:Node→ℝ)
 (sol:trueOperator 4 u=exteriorNL P)(sm:‖u‖≤295/100*(ext:ℝ))(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ∀j:Fin 504,(atRing (Tables.grid sourceIndex) (distIx j)).represented
     (coordOut P D u true j) (coordOut P D u false j):=by
 exact assembled_given P D u G (nonlinear_input P total) (physical_pole_size P total) sol sm total
variable {T:Type*}[TopologicalSpace T]
theorem map_from_guards (G:readyGuards) (P:T→(j:Fin 504)→AtSite j)(H:FamilyCharts P)
 (total:∀x,(∑j:Fin 504,(P x j).E)≤(85/1000:ℝ)^2):
 ∃D:FixedData,∃u:T→Node→ℝ,Continuous u ∧
 (∀x,trueOperator 4 (u x)=exteriorNL (P x)) ∧
 (∀c j,Continuous (fun x=>coordOut (P x) D (u x) c j)) ∧
 (∀x (j:Fin 504),(atRing (Tables.grid sourceIndex) (distIx j)).represented
   (coordOut (P x) D (u x) true j) (coordOut (P x) D (u x) false j)) ∧
 ∀x s,physicalOut (P x) D (u x) false (loc s 0)=polarValue (P x) s:=by
 obtain ⟨D⟩:=fixedPhysicalData
 obtain ⟨u,hc,eq,ub⟩:=one_continuous_exterior P H total
 have sm(x:T):‖u x‖≤(295/100)*(ext:ℝ):=(ub x).trans (mul_le_mul_of_nonneg_left (nonlinear_input (P x) (total x)) (by norm_num))
 exact ⟨D,u,hc,eq,cont_chart_output P H D u hc sm total,
  fun x=>all_504_from_guards G (P x) D (u x) (eq x) (sm x) (total x),fun x s=>actual_poles (P x) D (u x) s⟩
#print axioms map_from_guards
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
