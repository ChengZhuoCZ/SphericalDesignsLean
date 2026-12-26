import SphericalDesigns.Box954.PhysicalResidues
import SphericalDesigns.IsolatedRealEnergy
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar FiniteBand
open scoped ComplexConjugate
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
def orderKey (s:OrderSlot):Fin 953:=⟨s.2.val,by have:=s.2.isLt;have:=s.1.isLt;omega⟩
def unsignedRows (A:OrderSlot→ℂ):Fin 953→ℂ:=groupAmp orderKey A
lemma grouped_ring (N:ℕ)[NeZero N](A:OrderSlot→ℂ)(s:ℝ)(r:ZMod N):
 foldedAmplitudes ord A s r=residues (fun k:Fin 953=>unsignedRows A k*phase (k.val+1) (anchorAngle N s)) r:=by
 rw[residues_real]
 unfold foldedAmplitudes
 have e:(fun i:OrderSlot=>(ord i:ZMod N))=fun i=>((orderKey i).val:ZMod N)+1:=by
   funext i;simp [orderKey,ord]
 rw[e]
 apply (group_modulo (fun k:Fin 953=>(k.val:ZMod N)+1) orderKey (fun i=>A i*phase (ord i) (anchorAngle N s)) r).trans
 apply congrArg (fun v:Fin 953→ℂ=>phaseFold (fun k:Fin 953=>(k.val:ZMod N)+1) v r)
 funext k;unfold unsignedRows groupAmp
 rw[sum_mul];apply sum_congr rfl;intro i hi
 have ident:orderKey i=k:=(mem_filter.mp hi).2
 rw[←ident];rfl
lemma rotated_norm (A:Fin 953→ℂ)(s:ℝ)(u:Fin 953⊕Fin 953):
 ‖signedAmp (fun k:Fin 953=>A k*phase (k.val+1) s) u‖=‖signedAmp A u‖:=by
 have h(m:ℕ):‖phase m s‖=1:=by
   unfold phase;rw[←Complex.ofReal_natCast,←Complex.ofReal_mul];exact Complex.norm_exp_ofReal_mul_I _
 cases u <;>simp[signedAmp,norm_div,norm_mul,h]
lemma isolated_center (N:ℕ)[NeZero N](a:OrderSlot→ℂ)(s:ℝ):
 (∑u∈isolatedSet 953 N,‖signedAmp (unsignedRows a) u‖^2)
 ≤∑r:ZMod N,‖nonconstant (foldedAmplitudes ord a s) r‖^2:=by
 let b:=fun k:Fin 953=>unsignedRows a k*phase (k.val+1) (anchorAngle N s)
 have eq:foldedAmplitudes (N:=N) ord a s=residues b:=funext (grouped_ring N a s)
 rw[eq]
 have h:=centered_isolated (q:=N) b
 simpa only [b,rotated_norm] using h
lemma center_le_raw{N:ℕ}[NeZero N](f:ZMod N→ℂ):
 (∑r,‖nonconstant f r‖^2)≤∑r,‖f r‖^2:=by
 apply sum_le_sum;intro i _
 by_cases h:i=0
 · simp[h,nonconstant,sq_nonneg]
 · simp[nonconstant,h]
def isolatedBudget (N:ℕ)(a b:OrderSlot→ℂ):ℝ:=(N:ℝ)*
 ((∑u∈isolatedSet 953 N,‖signedAmp (unsignedRows a) u‖^2)+
 (∑u∈isolatedSet 953 N,‖signedAmp (unsignedRows b) u‖^2))
theorem isolated_budget_le (N:ℕ)(a b:OrderSlot→ℂ)(s:ℝ):
 isolatedBudget N a b≤ringMass N a b s:=by
 by_cases h:N=0
 · subst N;simp[isolatedBudget,ringMass]
 · letI:NeZero N:=⟨h⟩
   rw[ringMass,dif_neg h,sum_add_distrib]
   exact mul_le_mul_of_nonneg_left (add_le_add (isolated_center N a s) ((isolated_center N b s).trans (center_le_raw _))) (Nat.cast_nonneg N)
theorem physical_isolated_lower (q:chartCell)(y:OscRows 953):
 (∑j:Fin 504,
 (isolatedBudget (firstSize j) (fullCoeff q y j true true) (fullCoeff q y j true false)+
  isolatedBudget (secondSize j) (fullCoeff q y j false true) (fullCoeff q y j false false)))
 ≤actualFrame q y:=by
 rw[physical_residue_exact];apply sum_le_sum;intro j _
 exact add_le_add (isolated_budget_le ..) (isolated_budget_le ..)
#print axioms physical_isolated_lower
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
