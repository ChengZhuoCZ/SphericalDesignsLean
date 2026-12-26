import SphericalDesigns.Box954.PhysicalIsolated
import SphericalDesigns.StaggeredYoung
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered SphericalDesigns.Polar
open scoped ComplexConjugate
noncomputable section
def signedBin (N:ℕ)(r:ℤ):Finset (Fin 953⊕Fin 953):=
 univ.filter (fun u=>(positions u:ZMod N)=(r:ZMod N))
def aliasIx (N:ℕ)(r:ℤ)(u:Fin 953⊕Fin 953):ℤ:=(positions u-r)/N
lemma alias_identity {N:ℕ}{r:ℤ}{u:Fin 953⊕Fin 953}(h:u∈signedBin N r):
 positions u=r+aliasIx N r u*N:=by
 have e:((r:ZMod N))=(positions u:ZMod N):=(mem_filter.mp h).2.symm
 have hc:=Int.ediv_mul_cancel ((ZMod.intCast_eq_intCast_iff_dvd_sub r (positions u) N).mp e)
 dsimp[aliasIx];omega
lemma phaseZ_pos(m:ℕ)(s:ℝ):phaseZ m s=phase m s:=by unfold phaseZ phase;push_cast;rfl
lemma phaseZ_neg(m:ℤ)(s:ℝ):phaseZ (-m) s=conj (phaseZ m s):=by
 unfold phaseZ;rw[←Complex.exp_conj];push_cast;congr 1;simp <;>ring
lemma raw_rotated(a:Fin 953→ℂ)(s:ℝ)(u:Fin 953⊕Fin 953):
 signedAmp (fun k:Fin 953=>a k*phase (k.val+1) s) u =
 phaseZ (positions u) s*signedAmp a u:=by
 cases u with
 |inl k=>
  change a k*phase (k.val+1) s/2=phaseZ ((k.val:ℤ)+1) s*(a k/2)
  rw[←phaseZ_pos];push_cast;ring
 |inr k=>
  change conj (a k*phase (k.val+1) s)/2=phaseZ (-((k.val:ℤ)+1)) s*(conj (a k)/2)
  rw[phaseZ_neg,←phaseZ_pos,map_mul];push_cast;ring
lemma polygon_signed_bin(N:ℕ)[NeZero N](A:OrderSlot→ℂ)(s:ℝ)(r:ℤ):
 foldedAmplitudes ord A s (r:ZMod N)=∑u∈signedBin N r,
 phaseZ (r+aliasIx N r u*N) (anchorAngle N s)*signedAmp (unsignedRows A) u:=by
 rw[grouped_ring];unfold residues
 apply sum_congr rfl;intro u hu;rw[raw_rotated,←alias_identity (show u∈signedBin N r from hu)]
/-- Both actual polygon phases (including the southern quarter-step origin)
and all positive/negative signed orders are accounted for. No linear
independence of the two different latitudes is assumed. -/
theorem two_polygon_energy (N:ℕ)[NeZero N](A B:OrderSlot→ℂ)(s:ℝ)(r:ℤ):
 ‖foldedAmplitudes ord A s (r:ZMod N)‖^2+
 ‖foldedAmplitudes ord B (s+1/2) (r:ZMod N)‖^2 =
 2*(‖∑u∈signedBin N r,phaseZ (r+aliasIx N r u*N) (anchorAngle N s)*
   ((signedAmp (unsignedRows A) u+(-1:ℂ)^(aliasIx N r u)*signedAmp (unsignedRows B) u)/2)‖^2+
 ‖∑u∈signedBin N r,phaseZ (r+aliasIx N r u*N) (anchorAngle N s)*
   ((signedAmp (unsignedRows A) u-(-1:ℂ)^(aliasIx N r u)*signedAmp (unsignedRows B) u)/2)‖^2):=by
 rw[polygon_signed_bin,polygon_signed_bin]
 exact paired_exact (Nat.pos_of_ne_zero (NeZero.ne N)) .. 
#print axioms two_polygon_energy
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
