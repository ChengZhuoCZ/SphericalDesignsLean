import SphericalDesigns.SourceSolve954.Hankel
import SphericalDesigns.SourceSolve954.PolyWitness
import SphericalDesigns.SourceSolve954.Range
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open ExactWordConvolution Finset EndpointMatrix Polynomial
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 30000
def digitsP(i:ℕ):ℤ:=16*(sc*Pv[i]! - signed B104 (if i<125 then PolyData.PN else PolyData.PS) (124-i%125))-Pin[i]!*sc
theorem completeP(i:Fin 250):residual Pin Pv i.val=digitsP i.val:=by
 unfold residual digitsP
 rw[action_hankel]
 have h0:124-i.val%125<250:=by omega
 by_cases h:i.val<125
 · rw[show sel i.val=true by simp[sel,h],if_pos h]
   have hh:(HS true true Pv+HS true false Pv)=vec 250 (signed B104 PolyData.PN):=polyPN
   rw[hh,coeff_vec,if_pos h0]
 · rw[show sel i.val=false by simp[sel,h],if_neg h]
   have hh:(HS false true Pv+HS false false Pv)=vec 250 (signed B104 PolyData.PS):=polyPS
   rw[hh,coeff_vec,if_pos h0]
private theorem digitsOk : ((List.range 250).all (fun i=>decide (|digitsP i|≤2422738559588528)))=true:=by decide +kernel
theorem Presidual_final:‖op Tm (sol Pv)-rhs Pin‖≤11/10^13:=by
 have h(i:I250):|residual Pin Pv i.val|≤(2422738559588528:ℤ):=by
  rw[completeP];exact of_decide_eq_true (List.all_eq_true.mp digitsOk i.val (List.mem_range.mpr i.isLt))
 exact (from_int (m:=2422738559588528) h).trans (by norm_num[sc])
theorem Ppeak:‖sol Pv‖≤369/10000:=by
 have h:∀i:I250,|Pv[i.val]!|≤(36820365352:ℤ):=by decide +kernel
 exact (from_peak (m:=36820365352) h).trans (by norm_num)
#print axioms Presidual_final
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
