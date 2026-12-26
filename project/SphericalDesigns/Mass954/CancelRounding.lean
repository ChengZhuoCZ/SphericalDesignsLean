import SphericalDesigns.Mass954.PhysicalFrequency
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex Finset Kernel BoxFFT
noncomputable section
set_option maxHeartbeats 600000
lemma char_pow(b:ℤ)(n:ℕ):chi954 b (n:ZMod 1009)=chi954 b 1 ^ n:=by
 induction n with
 | zero=>simp[chi954]
 | succ n ih=>rw[Nat.cast_succ,chi_add,ih,pow_succ]
lemma char_full{k:ℤ}(band:-953≤k∧k≤953)(z:ZMod 1009):
 chi954 (center954 k) z=chi954 k z:=by
 have h:=congrArg (fun n:ℤ=>(n:ZMod 1009)) ((centered954 band).2.2)
 have zEq:(k:ZMod 1009)=(center954 k:ZMod 1009):=by simpa [show (1009:ZMod 1009)=0 by decide] using h
 unfold chi954;rw[zEq]
lemma char_one(k:ℤ):chi954 k 1=Complex.exp (((2*π*((k:ℝ)/1009):ℝ):ℂ)*I):=by
 have h:=chi_int k (1:ℤ)
 simpa only[Int.cast_one,phase,freq,Complex.ofReal_div,Complex.ofReal_intCast,Complex.ofReal_ofNat] using
   h.trans (by unfold phase freq;congr 1;push_cast;ring)
lemma spacing954:Transition.Geom.spacing 4=2*π*954/1009:=by
 norm_num[Transition.Geom.spacing,Transition.Mass.period,Transition.Mass.frequency]
lemma tau_multiplier(k:ℤ):
 I*(((k:ℝ)/954:ℝ):ℂ)*massSource (1009/954) (Transition.Geom.spacing 4) ((k:ℝ)/954)=
 (chi954 k 1-1)*(Real.cos (((k:ℝ)/954)/2):ℂ):=by
 rw[massSource,show ((k:ℝ)/954)/(1009/954)=(k:ℝ)/1009 by ring,spacing954,char_one,←tau_difference]
 push_cast;ring
/-- All integer rounding corrections cancel against the true 1009-period
mass solve, without pretending that the central pair has equal mass. -/
theorem actual_rounding_cancels{k:ℤ}(band:-953≤k∧k≤953):
 let c:=center954 k
 let u:ℝ:=(k:ℝ)/954
 (∑j:Fin 504,chi954 c (j.val:ZMod 1009)*((mass j:ℂ)-(ideal j:ℂ)))*(Real.cos (u/2):ℂ)
  + I*(u:ℂ)*linFrequency (1/2) u (read954 c (fun z=>trueMass true z.val))
                                (read954 c (fun z=>trueMass false z.val))=0:=by
 dsimp only;rw[full_mass_symbol band,←mul_assoc,tau_multiplier]
 let z:=chi954 k 1
 have e:=rounded_character z
 have h(j:Fin 504):chi954 (center954 k) (j.val:ZMod 1009)=z^j.val:=(char_full band _).trans (char_pow k j.val)
 simp_rw[h];unfold residualRead;simp_rw[h]
 change (∑j:Fin 504,z^j.val*((mass j:ℂ)-(ideal j:ℂ)))*_+ (z-1)*_*(∑j:Fin 504,z^j.val*(discrepancy (j.val+1):ℂ))=0
 simp_rw[mul_comm (z^_)];rw[e];ring
#print axioms actual_rounding_cancels
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
