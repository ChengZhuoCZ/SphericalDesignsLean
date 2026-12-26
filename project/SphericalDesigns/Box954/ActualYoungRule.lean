import SphericalDesigns.Box954.SourcePrice
import SphericalDesigns.NearestAlias
import SphericalDesigns.FoldedSymmetry
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
inductive AliasPlan where
 | discard | closest | fit (b c n:ℝ) (ad:Good b c n) (splitPair:Bool)
def planned : AliasPlan→Bool→ℤ→ℝ
 | .discard,_,_=>0
 | .closest,_,k=>nearest k
 | .fit b c n _ doPair,channel,k=>largest b c n (if doPair && !channel then -1 else 0) k
theorem planned_admissible(N:ℕ)(r:ℤ)(P:AliasPlan)(channel:Bool):
 Fits (signedBin N r) (fun u=>planned P channel (aliasIx N r u)):=by
 cases P with
 |discard=>exact .discard fun _ _=>le_rfl
 |closest=>
  exact fits_reindex _ (classKeys (binDepth N r)) _ (bin_alias_inj N r)
    (fun u hu=>keys_hit _ _ (le_sup (f:=fun v=>(aliasIx N r v).natAbs) hu)) _ (nearest_fit _)
 |fit b c n ad pair=>
  apply bin_admissible _ _ ad;cases pair <;>cases channel <;>simp
def rulePlan(d N r:ℕ)(north:Bool):AliasPlan:=
 if r=0 then .discard else
 if d=0 ∨ 100*r≤(if d=1 then 19 else 22)*N then .closest else
 if d=40 then
   if 1000*r≤320*N then .fit _ _ _ middle_prices.1 false else
   if 1000*r≤380*N then .fit _ _ _ middle_prices.2.1 false else
   if 1000*r≤410*N then .fit _ _ _ middle_prices.2.2.1 false else
   if 1000*r≤435*N then .fit _ _ _ middle_prices.2.2.2.1 false else
   if 1000*r≤450*N then .fit _ _ _ middle_prices.2.2.2.2.1 false else
   if 1000*r≤470*N then .fit _ _ _ middle_prices.2.2.2.2.2 false else .discard
 else if 41≤r ∧ r≤66 ∧17≤d ∧d≤27 then .fit _ _ _ pair_prices.2.2.2.2.2 true
 else if r≤66 then .fit _ _ _ pair_prices.1 true
 else if d≤44 then (if north then .fit _ _ _ pair_prices.2.2.1 true else .fit _ _ _ pair_prices.2.1 true)
 else (if north then .fit _ _ _ pair_prices.2.2.2.2.1 true else .fit _ _ _ pair_prices.2.2.2.1 true)
def realWeights(N:ℕ)(r:ℕ)(plan:AliasPlan)(chan:Bool)(u:Fin 953⊕Fin 953):ℝ:=
 if (signedBin N (r:ℤ)).card=1 then 1 else planned plan chan (aliasIx N r u)
lemma real_admissible(N:ℕ)(r:ℕ)(plan:AliasPlan)(chan:Bool):Fits (signedBin N r) (realWeights N r plan chan):=by
 by_cases e:(signedBin N (r:ℤ)).card=1
 · obtain ⟨u,he⟩:=card_eq_one.mp e
   exact .sole u he (by rw[realWeights,if_pos e])
 · have eq:realWeights N r plan chan=fun u=>planned plan chan (aliasIx N (r:ℤ) u):=by
     funext u;rw[realWeights,if_neg e]
   rw[eq];exact planned_admissible N (r:ℤ) plan chan
def price(N d:ℕ)[NeZero N](r:ZMod N)(A C:OrderSlot→ℂ)(dir:Bool):ℝ:=
 let u:=representativeMag r
 let p:=rulePlan d N u dir
 if r=0 then 0 else signedLower N u A C (realWeights N u p true) (realWeights N u p false)
/-- Exact positive-order physical ring estimate at each residue, with original thresholds,
both six-level exceptions, singleton overrides, finite-band truncation, the m=q/2
tie, and the purposely omitted zero residue. All s and both directions are arbitrary. -/
theorem price_valid (N d:ℕ)[NeZero N](r:ZMod N)(A C:OrderSlot→ℂ)(s:ℝ)(dir:Bool):
 price N d r A C dir≤‖nonconstant (foldedAmplitudes ord A s) r‖^2+
                       ‖nonconstant (foldedAmplitudes ord C (s+1/2)) r‖^2:=by
 unfold price
 by_cases e:r=0
 · simp[e,nonconstant]
 · simp only[if_neg e,nonconstant]
   rw[←representative_norm ord A s r,←representative_norm ord C (s+1/2) r]
   have h:=physical_pair_minorant N (representativeMag r:ℤ) s A C
    (realWeights N (representativeMag r) (rulePlan d N (representativeMag r) dir) true)
    (realWeights N (representativeMag r) (rulePlan d N (representativeMag r) dir) false)
    (real_admissible _ _ (rulePlan d N (representativeMag r) dir) true) (real_admissible _ _ (rulePlan d N (representativeMag r) dir) false)
   simpa only[Int.cast_natCast] using h
#print axioms price_valid
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
