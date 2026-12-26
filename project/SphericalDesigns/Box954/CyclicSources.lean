import SphericalDesigns.Box954.FixedFields
import SphericalDesigns.Box954.ActualGraph
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 700000
def cyclic(f:Bool→ℤ→ℂ)(c:Bool)(z:ZMod 1009):ℂ:=f c z.val
def isCyclic(f:Bool→ℤ→ℂ):Prop:=∀(c:Bool)(r:ℤ),cyclic f c (r:ZMod 1009)=f c r
lemma residue_dvd(r:ℤ):1009∣((r:ZMod 1009).val:ℤ)-r:=by
 apply (ZMod.intCast_eq_intCast_iff_dvd_sub r _ 1009).mp
 simp only[Int.cast_natCast,ZMod.natCast_zmod_val]
lemma native_period(f:ℤ→ℂ)(r:ℤ):
 Operator.sourcePeriod f 1009 (r:ZMod 1009).val=Operator.sourcePeriod f 1009 r:=
 period_match _ (residue_dvd r)
lemma mass_cyclic:isCyclic trueMass:=by
 intro c r;unfold cyclic trueMass
 apply sum_congr rfl;intro j _
 unfold BoxFFT.Mass954.actualKernel
 rw[period_match _ (show (1009:ℤ)∣(((r:ZMod 1009).val:ℤ)-(j.val:ℤ))-(r-(j.val:ℤ)) by
   simpa only[sub_sub_sub_cancel_right] using residue_dvd r)]
def polarGridField(c:Bool)(r:ℤ):ℂ:=Operator.sourcePeriod (defectCoeff c) 1009 r
def anchorGridField(c:Bool)(r:ℤ):ℂ:=Operator.sourcePeriod (taggedPulse c) 1009 r
lemma polar_cyclic:isCyclic polarGridField:=fun _ _=>native_period .. 
lemma anchor_cyclic:isCyclic anchorGridField:=fun _ _=>native_period .. 
lemma nonlinear_cyclic(P:(j:Fin 504)→AtSite j)(ok:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 isCyclic (actualNL P):=by
 intro c r
 have A:=actual_all_graph P c (r:ZMod 1009).val ok
 have B:=actual_all_graph P c r ok
 simp only[Int.cast_natCast,ZMod.natCast_zmod_val] at A
 exact A.unique B
def exteriorOf(f:Bool→ℤ→ℂ)(i:Node):ℝ:=sgn i*(f (sector i) (negbin i)).re
theorem grid_sol (f:Bool→ℤ→ℂ)(per:isCyclic f)(v:Node→ℝ)(sol:trueOperator 4 v=exteriorOf f):
 ∀i,trueOperator 4 v i=sgn i*((cyclic f) (sector i) (negbin i:ZMod 1009)).re:=by
 intro i;rw[per,sol];rfl
#print axioms nonlinear_cyclic
#print axioms mass_cyclic
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
