import SphericalDesigns.Mass954.RoundAll
import SphericalDesigns.Mass954.SolWords
import SphericalDesigns.Mass954.ProductF
import SphericalDesigns.Mass954.ProductT
import SphericalDesigns.Mass954.Projection
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open ExactWordConvolution
noncomputable section
set_option maxHeartbeats 500000
set_option maxRecDepth 65536
lemma plain_digit(P i:ℕ): Fast.negDigit P i=signed B104 P i:=by
 unfold Fast.negDigit signed unsigned B104
 rw[Nat.shiftRight_eq_div_pow,←pow_mul];rfl
theorem rounded_forcing(c:Bool)(r:ℤ):
 |(trueMass c r).re-(inWord c r:ℝ)/10^12|<72/10^9:=by
 let P:=if c then PT else PF
 have pass:numProductCheck c P:=by cases c;exact PF_ok;exact PT_ok
 apply true_forcing_rounded c P pass
 let i:Fin 1009:=⟨(r%1009).toNat,by omega⟩
 have e:=check_all c i
 unfold Fast.trueRound at e
 have eq:Fast.input c i.val=inWord c r:=by cases c <;> rfl
 change (Fast.negDigit P i.val+Fast.negDigit P (i.val+1009)-1024*10^9*Fast.input c i.val).natAbs≤_ at e
 rw[plain_digit,plain_digit,eq] at e
 unfold cyclic;rw[Int.abs_eq_natAbs];exact_mod_cast e
#print axioms rounded_forcing
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
