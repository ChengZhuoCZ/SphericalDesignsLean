import SphericalDesigns.SourceSolve954.Rows
import SphericalDesigns.SourceSolve954.SourceData
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Full Finset
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 32768
def sourceInt(v:Array ℤ)(c:Bool)(k:ℤ):ℤ:=if (-k).toNat<125 ∧ k≤0 then v[(-k).toNat+(if c then 0 else 125)]! else 0
lemma inner_word(v:Array ℤ)(c:Bool)(k:ℤ):
 innerData c (sol v) k=(sourceInt v c k:ℝ)/10^12:=by unfold innerData sourceInt;split_ifs <;>simp_all[sol,northIx]
def rowTotal(v:Array ℤ)(r c:Bool):ℤ:=∑k∈retained 125,center (k+125).toNat r c*sourceInt v c k
theorem atOrigin (v:Array ℤ)(r c:Bool):finiteAct r c (liftInput 0 (northExtend (sol v)) c)=
 ((rowTotal v r c:ℤ):ℂ)/(2^48*10^12):=by
 unfold finiteAct rowTotal;push_cast
 simp only[sum_div]
 apply sum_congr rfl;intro k hk
 rw[row0_formula c (sol v) k hk,inner_word];unfold core;push_cast;ring
theorem origin_word (v:Array ℤ)(r:Bool):approximateBody r 0 (sol v)=
 (((rowTotal v r true+rowTotal v r false:ℤ):ℂ))/(2^48*10^12):=by
 unfold approximateBody;rw[atOrigin,atOrigin,←add_div,Int.cast_add]
theorem opposite_word (v:Array ℤ)(r:Bool):approximateBody r 504 (sol v)=0:=by
 unfold approximateBody finiteAct
 have eq(c:Bool):∑k∈retained 125,core r c k*liftInput 504 (northExtend (sol v)) c k=0:=
  sum_eq_zero (fun k hk=>by rw[south_missing c (sol v) k hk,mul_zero])
 rw[eq,eq,add_zero]
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
