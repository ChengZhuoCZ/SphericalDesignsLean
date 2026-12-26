import SphericalDesigns.ResidueParseval
namespace SphericalDesigns.Wind
open Finset Complex
noncomputable section
set_option maxHeartbeats 700000
abbrev Frequencies(L:ℕ):=Fin (2*L+1)
def signedK {L:ℕ}(i:Frequencies L):ℤ:=i.val-(L:ℤ)
def valK{L:ℕ}(i:Frequencies L):ℝ:=(signedK i:ℝ)/(L:ℝ)
def classOf(L M:ℕ)(r:ZMod M):Finset (Frequencies L):=univ.filter (fun i=>(signedK i:ZMod M)=r)
lemma k_limits{L:ℕ}(i:Frequencies L):-(L:ℤ)≤signedK i ∧ signedK i≤L:=by unfold signedK;have:=i.isLt;omega
lemma val_limits{L:ℕ}(l:0<L)(i:Frequencies L):-1≤valK i ∧ valK i≤1:=by
 have p:0<(L:ℝ):=by exact_mod_cast l
 have h:=k_limits i
 have n:-(L:ℝ)≤(signedK i:ℝ):=by exact_mod_cast h.1
 have y:((signedK i:ℤ):ℝ)≤L:=by exact_mod_cast h.2
 unfold valK;constructor
 · apply (le_div_iff₀ p).mpr;linarith
 · apply (div_le_iff₀ p).mpr;linarith
lemma gap_pos {L M:ℕ}(lm:L<M){r:ZMod M}{i j:Frequencies L}
 (hp:i∈classOf L M r)(hq:j∈classOf L M r)(h: signedK i<signedK j):signedK j-signedK i=(M:ℤ):=by
 have same:((signedK i:ℤ):ZMod M)=(signedK j:ZMod M):=(mem_filter.mp hp).2.trans (mem_filter.mp hq).2.symm
 obtain ⟨d,eq⟩:=(ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp same
 have p:0<(M:ℤ):=by omega
 have u:0<d:=by by_contra! e;have z:=mul_nonpos_of_nonneg_of_nonpos p.le e;omega
 have a:=k_limits i;have b:=k_limits j
 have v:d<2:=by by_contra! e;have z:=mul_le_mul_of_nonneg_left e p.le;omega
 have e:d=1:=by omega
 rwa[e,mul_one] at eq
lemma gap {L M:ℕ}(lm:L<M){r:ZMod M}{i j:Frequencies L}(hp:i∈classOf L M r)(hq:j∈classOf L M r)(ne:i≠j):
 |signedK i-signedK j|=(M:ℤ):=by
 have diff:signedK i≠signedK j:=by intro h;apply ne;apply Fin.ext;unfold signedK at h;omega
 rcases lt_or_gt_of_ne diff with h|h
 · rw[abs_of_nonpos (by omega)];have t:=gap_pos lm hp hq h;omega
 · rw[abs_of_nonneg (by omega)];exact gap_pos lm hq hp h
lemma class_size{L M:ℕ}(lm:L<M)(r:ZMod M):(classOf L M r).card≤2:=by
 by_contra! h
 obtain ⟨i,j,k,i0,j0,k0,ij,ik,jk⟩:=two_lt_card_iff.mp h
 have p:=gap lm i0 j0 ij;have q:=gap lm i0 k0 ik;have s:=gap lm j0 k0 jk
 have mp:0<(M:ℤ):=by omega
 simp only[abs_eq_max_neg] at p q s;omega
lemma real_gap{L M:ℕ}(l:0<L)(lm:L<M){r:ZMod M}{i j:Frequencies L}(p:i∈classOf L M r)(q:j∈classOf L M r)(ne:i≠j):
 |valK i-valK j|=(M:ℝ)/L:=by
 have t:=gap lm p q ne
 have z:|((signedK i:ℤ):ℝ)-((signedK j:ℤ):ℝ)|=(M:ℝ):=by exact_mod_cast t
 simp only[valK,←sub_div,abs_div,abs_of_pos (show 0<(L:ℝ) by exact_mod_cast l),z]
#print axioms class_size
end
end SphericalDesigns.Wind
