import SphericalDesigns.Box954.OrderFrameSlices
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered SphericalDesigns.Polar
noncomputable section
def bothAtoms(k:Fin 953)(s:Finset (Fin 953⊕Fin 953))(f:(Fin 953⊕Fin 953)→ℝ):ℝ:=
 (if Sum.inl k∈s then f (.inl k) else 0)+(if Sum.inr k∈s then f (.inr k) else 0)
lemma two_atoms(k:Fin 953)(s:Finset (Fin 953⊕Fin 953))(f:(Fin 953⊕Fin 953)→ℝ):
 (∑u∈s,if unsignedKey u=k then f u else 0)=bothAtoms k s f:=by
 classical
 let g(u:Fin 953⊕Fin 953):ℝ:=if u∈s then f u else 0
 have zz:(∑u∈s,if unsignedKey u=k then f u else 0)=(∑u:Fin 953⊕Fin 953,if unsignedKey u=k then g u else 0):=by
   calc (∑u∈s,if unsignedKey u=k then f u else 0)=∑u:Fin 953⊕Fin 953,if u∈s then (if unsignedKey u=k then f u else 0) else 0:=by simp
        _ = _ :=by
             apply sum_congr rfl;intro u _;by_cases h:u∈s <;>by_cases e:unsignedKey u=k <;>simp[g,h,e]
 rw[zz,Fintype.sum_sum_type]
 simp only[unsignedKey,Sum.elim_inl,Sum.elim_inr,id_eq,Finset.sum_ite_eq',mem_univ,if_true,g,bothAtoms]
def pairedStencil(k:Fin 953)(N:ℕ)(r:ℤ)(a c:OrderSlot→ℂ)(w v:(Fin 953⊕Fin 953)→ℝ):ℝ:=
 2*(bothAtoms k (signedBin N r) (fun u=>w u*‖jointLane true N r a c u‖^2)+
    bothAtoms k (signedBin N r) (fun u=>v u*‖jointLane false N r a c u‖^2))
lemma slice_stencil(k:Fin 953)(N:ℕ)(r:ℤ)(a c:OrderSlot→ℂ)(w v:(Fin 953⊕Fin 953)→ℝ):
 signedLower N r (cut k a) (cut k c) w v=pairedStencil k N r a c w v:=by
 have one(b:Bool)(f:(Fin 953⊕Fin 953)→ℝ):
  (∑u∈signedBin N r,f u*‖jointLane b N r (cut k a) (cut k c) u‖^2)=
    bothAtoms k (signedBin N r) (fun u=>f u*‖jointLane b N r a c u‖^2):=by
  rw[←two_atoms];apply sum_congr rfl;intro u _;rw[lane_cut];split <;>simp
 rw[signedLower,pairedStencil,one,one]
def circularPrice(k:Fin 953)(N d:ℕ)[NeZero N](r:ZMod N)(a c:OrderSlot→ℂ)(dir:Bool):ℝ:=
 price N d r (cut k a) (cut k c) dir
lemma price_support(k:Fin 953)(N d:ℕ)[NeZero N](r:ZMod N)(a c:OrderSlot→ℂ)(dir:Bool)
 (h:r≠(k.val+1:ZMod N))(h':r≠ -(k.val+1:ZMod N)):circularPrice k N d r a c dir=0:=by
 have neq(v:Fin 953⊕Fin 953)(e:v=.inl k∨v=.inr k):v∉signedBin N (representativeMag r):=by
  intro hm
  have z:((positions v:ℤ):ZMod N)=(representativeMag r:ZMod N):=by simpa only[Int.cast_natCast] using (mem_filter.mp hm).2
  rcases representative_cases r with u|u <;>rw[u] at z <;>rcases e with e|e <;>subst v <;>
   simp only[positions,Sum.elim_inl,Sum.elim_inr,Int.cast_add,Int.cast_one,Int.cast_natCast,Int.cast_neg] at z
  · exact h z.symm
  · exact h' z.symm
  · exact h' (by simpa using congrArg Neg.neg z.symm)
  · exact h (by simpa using congrArg Neg.neg z.symm)
 unfold circularPrice price
 split
 · rfl
 · rw[slice_stencil];simp only[pairedStencil,bothAtoms,neq _ (Or.inl rfl),neq _ (Or.inr rfl),if_false,add_zero,mul_zero]
lemma price_neg(k:Fin 953)(N d:ℕ)[NeZero N](r:ZMod N)(a c:OrderSlot→ℂ)(dir:Bool):
 circularPrice k N d (-r) a c dir=circularPrice k N d r a c dir:=by
 simp only[circularPrice,price,representativeMag,neg_neg,neg_eq_zero,min_comm (-r).val r.val]
/-- The genuine signed piece for a fixed meridional order only needs the two
actual bins, including coincident half-mesh/zero bins rather than double-counting. -/
theorem bin_pair (k:Fin 953)(N d:ℕ)[NeZero N](a c:OrderSlot→ℂ)(dir:Bool):
 (∑r:ZMod N,circularPrice k N d r a c dir)=
 (if (k.val+1:ZMod N)= -(k.val+1:ZMod N) then 1 else 2)*circularPrice k N d (k.val+1) a c dir:=by
 classical
 let m:ZMod N:=k.val+1
 let f(r:ZMod N):ℝ:=circularPrice k N d r a c dir
 change (∑r,f r)=(if m= -m then 1 else 2)*f m
 have support(r)(r1:r≠m)(r2:r≠ -m):f r=0:=price_support k N d r a c dir r1 r2
 have eq:(∑r,f r)=∑r∈({m,-m}:Finset (ZMod N)),f r:=by
  symm;apply sum_subset (subset_univ _);intro x _ hx
  simp only[mem_insert,mem_singleton,not_or] at hx
  exact support x hx.1 hx.2
 rw[eq];by_cases e:m= -m
 · simp only[if_pos e,one_mul];rw[←e];simp
 · rw[if_neg e,sum_insert (by simpa using e),sum_singleton];change _ + circularPrice k N d (-m) a c dir=_;rw[price_neg];ring
#print axioms bin_pair
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
