import SphericalDesigns.Box954.JointAliasBounds
import SphericalDesigns.LongitudeTransfer
import SphericalDesigns.LongitudePolicy
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered
noncomputable section
lemma keys_hit (x:ℤ)(K:ℕ)(h:x.natAbs≤K):x∈classKeys K:=by
 by_cases u:2≤|x|
 · have a:|x|≤(K:ℤ)+1:=by rw[Int.abs_eq_natAbs];omega
   simp only[classKeys,mem_insert];right;right;right;exact outside_mem u a
 · have e:x=0∨x= -1∨x=1:=by
     by_cases v:0≤x <;> [rw[abs_of_nonneg v] at u;rw[abs_of_neg (by omega:x<0)] at u] <;> omega
   rcases e with p|p|p <;>subst x <;>simp[classKeys]
def binDepth(N:ℕ)(r:ℤ):ℕ:= (signedBin N r).sup (fun i=>(aliasIx N r i).natAbs)
lemma bin_alias_inj(N:ℕ)(r:ℤ):Set.InjOn (aliasIx N r) (signedBin N r):=by
 intro i hi j hj eq
 apply pos_inj;rw[alias_identity hi,alias_identity hj,eq]
lemma bin_admissible (N:ℕ)(r:ℤ){b c n:ℝ}(g:Good b c n)(p:ℤ)(hp:p=0∨p= -1):
 Fits (signedBin N r) (fun u=>largest b c n p (aliasIx N r u)):=by
 let K:=binDepth N r
 exact fits_reindex _ (classKeys K) _ (bin_alias_inj N r)
   (fun u hu=>keys_hit _ _ (le_sup (f:=fun v=>(aliasIx N r v).natAbs) hu)) _ (two_prices K g p hp)
/-- From true physical staggered longitude energy to a diagonal pair of
signed univariate band contributions. No missing order is an assumption,
including when the nearer source is absent at the finite band boundary. -/
theorem physical_closest_pair(N:ℕ)[NeZero N](r:ℤ)(s:ℝ)(A C:OrderSlot→ℂ){b c n:ℝ}(g:Good b c n):
 signedLower N r A C (fun u=>largest b c n 0 (aliasIx N r u))
       (fun u=>largest b c n (-1) (aliasIx N r u))
 ≤‖foldedAmplitudes ord A s (r:ZMod N)‖^2+‖foldedAmplitudes ord C (s+1/2) (r:ZMod N)‖^2:=
 physical_pair_minorant _ _ _ _ _ _ _ (bin_admissible _ _ g _ (Or.inl rfl))
      (bin_admissible _ _ g _ (Or.inr rfl))
#print axioms physical_closest_pair
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
