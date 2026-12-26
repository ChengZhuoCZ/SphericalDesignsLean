import SphericalDesigns.SourceSolve954.Rows
import SphericalDesigns.Box954.NonlinearCosineAction
import SphericalDesigns.LatitudeResidueRead
import SphericalDesigns.LatitudeReflectionMode
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Full
noncomputable section
set_option maxHeartbeats 600000
def gaugeWord(c:Bool)(v:Node→ℝ)(z:ZMod 1009):ℂ:=
 if hz:z.val<middle 4+250 then
 let i:=given c ⟨z.val,hz⟩
 (sgn i*v i:ℝ)
 else 0
lemma sampling_congr (v:Node→ℝ)(r k:ℤ)(c:Bool):
 liftInput r v c k=gaugeWord c v ((r:ZMod 1009)-(k:ZMod 1009)):=by
 rw[←Int.cast_sub]
 have e:((r-k:ℤ):ZMod 1009).val=((r-k)%1009).toNat:=by
  exact_mod_cast congrArg Int.toNat (ZMod.val_intCast (n:=1009) (r-k))
 unfold liftInput lookupN gaugeWord
 simp only[e]
 split_ifs <;>rfl
lemma genuine_ac(r c:Bool):Summable (fun j:ℤ=>‖genuine r c j‖):=by
 apply Operator.absolute (M:=120000000000000000)
 intro j nj
 have d:=Operator.genuine_decay r c (4:Fin 50) (-j) (neg_ne_zero.mpr nj)
 simp only[Int.cast_neg,abs_neg] at d
 exact d.trans (div_le_div_of_nonneg_right Operator.crudeM (by positivity))
def gridAction(r c:Bool)(v:Node→ℝ)(z:ZMod 1009):ℂ:=
 ∑'k:ℤ,genuine r c k*gaugeWord c v (z-(k:ZMod 1009))
lemma grids_are_body(r:Bool)(v:Node→ℝ)(z:ZMod 1009):
   body r z.val v=gridAction r true v z+gridAction r false v z:=by
 unfold body action gridAction;simp_rw[sampling_congr];rw[Int.cast_natCast,ZMod.natCast_zmod_val]
lemma gauge_symbol(r c:Bool)(v:Node→ℝ){b:ℤ}
 (bb:(b:ℝ)/1009∈Set.Icc (-(1/2):ℝ) (1/2)):
 read954 b (gridAction r c v)=Operator.blendF (exteriorActual r c (Operator.realRatio 4)) ((b:ℝ)/1009)*read954 b (gaugeWord c v):=by
 apply actual_cyclic_convolution (fun k:ℤ=>(k:ZMod 1009)) (chi954 b) (gaugeWord c v) _ (chi_add b) (genuine_ac r c)
 simp_rw[chi_int]
 exact Operator.symbol_series _ (BoxFFT.ext_cont _ _ (BoxFFT.inh 4)) (genuine_ac r c) bb
/-- Before throwing away exterior output sites, both true gauge fields are
transformed by exactly the continuously blended two by two multiplier. -/
theorem true_body_read(r:Bool)(v:Node→ℝ){b:ℤ}
 (bb:(b:ℝ)/1009∈Set.Icc (-(1/2):ℝ) (1/2)):
 read954 b (fun z=>body r z.val v)=
 Operator.blendF (exteriorActual r true (Operator.realRatio 4)) ((b:ℝ)/1009)*read954 b (gaugeWord true v)+
 Operator.blendF (exteriorActual r false (Operator.realRatio 4)) ((b:ℝ)/1009)*read954 b (gaugeWord false v):=by
 rw[←gauge_symbol r true v bb,←gauge_symbol r false v bb]
 unfold read954;simp_rw[grids_are_body,mul_add,Finset.sum_add_distrib]
#print axioms true_body_read
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
