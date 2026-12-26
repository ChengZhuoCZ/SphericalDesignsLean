import SphericalDesigns.Box954.MapTight
import SphericalDesigns.Box954.BoxAssembly
import SphericalDesigns.Box954.PhysicalVelocityMap
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.PoleNormalization Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full Transition.Geom
noncomputable section
set_option maxHeartbeats 1150000
theorem assembled_given (P:(j:Fin 504)→AtSite j)(D:FixedData)(u:Node→ℝ)
 (guards:∀r:Fin 116,∃a:FastDual.RawRow,GuardTable.Safe r.val a)
 (extok:‖exteriorNL P‖≤(ext:ℝ))(ends:∀s,‖actualNL P false (PortCheck.slotY s)‖<385/1000+(ep:ℝ))
 (sol:trueOperator 4 u=exteriorNL P)(sm:‖u‖≤295/100*(ext:ℝ))(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ∀j:Fin 504,(atRing (Tables.grid sourceIndex) (distIx j)).represented
     (coordOut P D u true j) (coordOut P D u false j):=by
 apply assembled_box
 · intro r s;dsimp only
   rcases physical_near P D r s u sol (guards r) extok ends sm total with ⟨z,p,_⟩|q
   · exact .inl ⟨z,p⟩
   · exact .inr q
 · intro c j jl ju;exact far_inward P D u total ends sm c j jl ju
variable {T:Type*}[TopologicalSpace T]
theorem cont_chart_output(P:T→(j:Fin 504)→AtSite j)(H:FamilyCharts P)(D:FixedData)(u:T→Node→ℝ)
 (hu:Continuous u)(bound:∀x,‖u x‖≤(295/100)*(ext:ℝ))
 (total:∀x,(∑j:Fin 504,(P x j).E)≤(85/1000:ℝ)^2)(c:Bool)(j:Fin 504):
 Continuous (fun x=>coordOut (P x) D (u x) c j):=by
 have prepC(k:Bool)(i:Fin 504):Continuous (fun x=>prep (P x) D (u x) k i):=
  continuous_const.add ((Complex.continuous_re.comp (cont_actualNL P H total k i)).add
     (Complex.continuous_re.comp (continuous_body_on k i u hu bound)))
 have rhs(s:Bool):Continuous (fun x=>anchorRHS (P x) D s (u x)):=by
   unfold anchorRHS polarValue;exact ((((H.X _).pow 2).div_const _).sub continuous_const).sub (prepC _ _)
 have alp(s:Bool):Continuous (fun x=>alpha (P x) D s (u x)):=by
   cases s <;>simp only[alpha,Bool.false_eq_true,↓reduceIte,direct,remote] <;> fun_prop (disch:=assumption)
 have phys:Continuous (fun x=>physicalOut (P x) D (u x) c j):=
  ((prepC c j).add (continuous_const.mul (alp false))).add (continuous_const.mul (alp true))
 unfold coordOut;split_ifs
 · exact continuous_const
 · exact continuous_const.mul phys
#print axioms assembled_given
#print axioms cont_chart_output
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
