import SphericalDesigns.GroupedRealFrequencies
import SphericalDesigns.UniformNoAlias
namespace SphericalDesigns.Construction.FiniteBand
open Finset Complex
open scoped ComplexConjugate
noncomputable section
variable {q t:ℕ} [NeZero q]
/-- A residue bin of the physical, real-valued longitude polynomial, with both signs present. -/
def positions (u:Fin t⊕Fin t):ℤ:=u.elim (fun k=>k.val+1) (fun k=>-(k.val+1:ℤ))
def signedAmp (a:Fin t→ℂ)(u:Fin t⊕Fin t):ℂ:=u.elim (fun i=>a i/2) (fun i=>conj (a i)/2)
lemma positions_ne(u:Fin t⊕Fin t):positions u≠0:=by cases u <;>simp[positions] <;> omega
lemma band_pos(u:Fin t⊕Fin t):|positions u|<(t+1:ℤ):=by
 cases u with
 |inl k=>change |(k.val:ℤ)+1|<_ ;rw[abs_of_nonneg (by omega)];omega
 |inr k=>change |-((k.val:ℤ)+1)|<_ ;rw[abs_neg,abs_of_nonneg (by omega)];omega
lemma pos_inj:Function.Injective (@positions t):=by
 intro u v e
 cases u with
 |inl u=>cases v with
         |inl v=>simp [positions] at e;exact congrArg Sum.inl (Fin.ext e)
         |inr v=>simp [positions] at e;omega
 |inr u=>cases v with
         |inr v=>simp [positions] at e;exact congrArg Sum.inr (Fin.ext e)
         |inl v=>simp [positions] at e;omega
def residues (a:Fin t→ℂ)(r:ZMod q):ℂ:=
 ∑u∈univ.filter (fun u:Fin t⊕Fin t=>(positions u:ZMod q)=r),signedAmp a u
lemma residues_real (a:Fin t→ℂ)(r:ZMod q):
 residues a r=phaseFold (fun i:Fin t=>(i.val:ZMod q)+1) a r:=by
 classical
 simp only[residues,sum_filter,Fintype.sum_sum_type,positions,signedAmp,Sum.elim_inl,Sum.elim_inr,
   Int.cast_add,Int.cast_natCast,Int.cast_one,Int.cast_neg,phaseFold]
 rw[←sum_add_distrib]
 apply sum_congr rfl;intro i _
 rw[add_div];congr 1 <;>split <;>simp_all
def isolatedSet(t q:ℕ):Finset (Fin t⊕Fin t):=univ.filter (fun u=>(t:ℤ)+1+|positions u|≤q)
/-- Simultaneous exact unit weight on every isolated signed order; for real modes
the two complex entries each contain the factor 1/2. In particular centering does not
alter these bins, including the endpoint q=t+1+|m|. -/
lemma centered_isolated (a:Fin t→ℂ):
 (∑u∈isolatedSet t q,‖signedAmp a u‖^2)≤∑r:ZMod q,‖nonconstant (residues a) r‖^2:=by
 classical
 let s:=isolatedSet t q
 let f:Fin t⊕Fin t→ZMod q:=fun u=>positions u
 let z:ZMod q→ℝ:=fun r=>‖nonconstant (residues a) r‖^2
 have hq(u)(h:u∈s):(t:ℤ)+1+|positions u|≤q:=(mem_filter.mp h).2
 have hL:((t+1:ℕ):ℤ)=(t:ℤ)+1:=by push_cast;rfl
 have hband(u:Fin t⊕Fin t):|positions u|<((t+1:ℕ):ℤ):=hL.symm ▸ band_pos u
 have hf:Set.InjOn f (s:Set (Fin t⊕Fin t)):=fun i hi j hj eq=>pos_inj (isolated (L:=t+1) (hband i) (hL.symm ▸ hq j hj) eq)
 have ev(u)(hu:u∈s):z (f u)=‖signedAmp a u‖^2:=by
   have ve:residues a (f u)=signedAmp a u:=residue_value (L:=t+1) positions pos_inj hband _ _ (hL.symm ▸ hq u hu)
   have ne:f u≠0:=by
     intro he
     have zero:(((0:ℤ):ZMod q))=f u:=by simpa using he.symm
     have eq:=isolated (m:=positions u) (k:=0) (L:=t+1) (by rw[hL];simp) (hL.symm ▸ hq u hu) zero
     exact positions_ne u eq.symm
   simp[z,nonconstant,ne,ve]
 calc
  _ = ∑u∈s,z (f u):=sum_congr rfl (fun u hu=>(ev u hu).symm)
  _ = ∑r∈s.image f,z r := (sum_image hf).symm
  _ ≤ ∑r,z r:=sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _=>sq_nonneg _)
#print axioms centered_isolated
end
end SphericalDesigns.Construction.FiniteBand
