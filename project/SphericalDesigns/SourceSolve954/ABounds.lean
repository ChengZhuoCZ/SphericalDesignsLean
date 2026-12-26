import SphericalDesigns.SourceSolve954.Hankel
import SphericalDesigns.SourceSolve954.PolyWitness
import SphericalDesigns.SourceSolve954.Range
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open ExactWordConvolution Finset EndpointMatrix Polynomial
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 30000
def digitsA(i:ℕ):ℤ:=16*(sc*Av[i]! - signed B104 (if i<125 then PolyData.AN else PolyData.AS) (124-i%125))-Ain[i]!*sc
theorem completeA(i:Fin 250):residual Ain Av i.val=digitsA i.val:=by
 unfold residual digitsA
 rw[action_hankel]
 have h0:124-i.val%125<250:=by omega
 by_cases h:i.val<125
 · rw[show sel i.val=true by simp[sel,h],if_pos h]
   have hh:(HS true true Av+HS true false Av)=vec 250 (signed B104 PolyData.AN):=polyAN
   rw[hh,coeff_vec,if_pos h0]
 · rw[show sel i.val=false by simp[sel,h],if_neg h]
   have hh:(HS false true Av+HS false false Av)=vec 250 (signed B104 PolyData.AS):=polyAS
   rw[hh,coeff_vec,if_pos h0]
private theorem digitsOk : ((List.range 250).all (fun i=>decide (|digitsA i|≤4723324159326496)))=true:=by decide +kernel
theorem Aresidual_final:‖op Tm (sol Av)-rhs Ain‖≤11/10^13:=by
 have h(i:I250):|residual Ain Av i.val|≤(4723324159326496:ℤ):=by
  rw[completeA];exact of_decide_eq_true (List.all_eq_true.mp digitsOk i.val (List.mem_range.mpr i.isLt))
 exact (from_int (m:=4723324159326496) h).trans (by norm_num[sc])
theorem Apeak:‖sol Av‖≤203/10000:=by
 have h:∀i:I250,|Av[i.val]!|≤(20279241398:ℤ):=by decide +kernel
 exact (from_peak (m:=20279241398) h).trans (by norm_num)
#print axioms Aresidual_final
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
