import SphericalDesigns.WindTail.PhysicalGrid
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1700000
def centerAt(L M j:ℕ):ℝ:=(j:ℝ)*mesh L M+(3/4)*mesh L M
def kept(r L M:ℕ):Finset ℕ:=(range M).filter (fun j=>((r:ℝ)+2)/(144/125)≤wScale L (centerAt L M j))
def actualSite {M:ℕ}(L:ℕ)(z s:Shift M)(b:Bool)(j:ℕ):ℝ:=site L z s b (j:ZMod M)+(3/4)*mesh L M
lemma real_mesh {L M:ℕ}(lp:0<L)(lm:L<M)(lo:1057/1000≤(M:ℝ)/L)(hi:(M:ℝ)/L≤1060/1000):
 592/100≤mesh L M ∧ mesh L M≤6:=by
 have p:0<(L:ℝ):=by exact_mod_cast lp
 have q:0<(M:ℝ):=by exact_mod_cast (lp.trans lm)
 have a:1057/1000*L≤(M:ℝ):=(le_div_iff₀ p).1 lo
 have b:(M:ℝ)≤1060/1000*L:=(div_le_iff₀ p).1 hi
 unfold mesh Tperiod;constructor
 · apply (le_div_iff₀ q).2;nlinarith only[b,mul_le_mul_of_nonneg_right Real.pi_gt_d6.le p.le]
 · apply (div_le_iff₀ q).2;nlinarith only[a,mul_le_mul_of_nonneg_right Real.pi_lt_d6.le p.le]
lemma center_interval {L M j:ℕ}(hm:j<M)(hp:0≤mesh L M):0≤centerAt L M j ∧ centerAt L M j≤2*π*L:=by
 have mp:(M:ℝ)≠0:=by exact_mod_cast (by omega:M≠0)
 have eq: (M:ℝ)*mesh L M=2*π*L:=by unfold mesh Tperiod;field_simp
 unfold centerAt;constructor
 · positivity
 · rw[←eq];have jle:(j:ℝ)+1≤M:=by exact_mod_cast hm
   linarith only[mul_le_mul_of_nonneg_right jle hp,hp]
lemma site_gap {M:ℕ}[NeZero M](L:ℕ)(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S)(b:Bool)(j:ℕ)(hj:j<M):
 |actualSite L z s b j-centerAt L M j|≤3/5:=by
 have v:(j:ZMod M).val=j:=by rw[ZMod.val_natCast,Nat.mod_eq_of_lt hj]
 have lim:=shift_bound z s hz hs b (j:ZMod M)
 have A:=abs_le.mp lim
 unfold actualSite site centerAt;rw[v]
 cases b <;>simp only[Bool.false_eq_true,if_true,if_false] <;>apply abs_le.mpr <;>
 constructor <;>unfold δ Z S at A <;>linarith only[A.1,A.2]
lemma univ_range {M:ℕ}[NeZero M](F:ZMod M→ℝ):(∑j,F j)=∑j∈range M,F (j:ZMod M):=by
 rw[←Fin.sum_univ_eq_sum_range]
 symm;apply Fintype.sum_equiv (ZMod.finEquiv M).toEquiv
 intro i;apply congrArg F
 cases M with
 | zero=>exact False.elim (NeZero.ne 0 rfl)
 | succ n=>exact ZMod.natCast_zmod_val (n:=n+1) i
theorem retained_grid {r k L M:ℕ}[NeZero M](top:r+2+k<L)(high:310≤r+2)(lm:L<M)
 (al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)(w:Fin (k+1)→ℂ)
 (z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 let m:ℝ:=r+2;let f:=nativePsi (r+2) k L w
 21/10000*(∫y in (0:ℝ)..π*L,physicalFour m L f y) ≤
 mesh L M*∑j∈kept r L M,pairSigned m L f (actualSite L z s false j) (actualSite L z s true j)+
 5/10^5*nativeEnergy (r+1) k w:=by
 let h:=mesh L M;let c:ℝ:=3/4*h;let m:ℝ:=r+2;let cut:=m/(144/125)
 let W:=fun j=>wScale L (centerAt L M j)
 let a:=actualSite L z s false;let b:=actualSite L z s true
 let F:=fun j=>pairSigned m L (nativePsi (r+2) k L w) (a j) (b j)
 let grid:=range M;let rem:=grid.filter (fun j=>¬cut≤W j)
 let neg:=rem.filter (fun j=>W j≤-cut);let cap:=rem.filter (fun j=>¬W j≤-cut)
 have hl:=real_mesh (by omega) lm al ah
 have hp:0≤h:=by dsimp[h];linarith only[hl.1]
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have cp:0<cut:=by dsimp[cut,m];positivity
 have hrem(j:ℕ)(hj:j∈rem):j<M ∧ W j<cut:=by
   obtain ⟨a,b⟩:=mem_filter.mp hj;exact ⟨mem_range.mp a,lt_of_not_ge b⟩
 have base(j:ℕ)(hj:j<M):0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L:=center_interval hj hp
 have nI(j:ℕ)(hj:j∈neg):π*L≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L:=by
   obtain ⟨inR,nn⟩:=mem_filter.mp hj;obtain ⟨jM,jw⟩:=hrem j inR
   obtain ⟨u,v⟩:=base j jM;refine ⟨?_,v⟩;by_contra! bad
   have H:0≤W j:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg u lp.le) ((div_le_iff₀ lp).2 bad.le))
   linarith only[H,cp,nn]
 have d(j:ℕ)(hj:j∈cap ∨ j∈neg):|a j-((j:ℝ)*h+c)|≤9/10 ∧ |b j-((j:ℝ)*h+c)|≤9/10:=by
   have J:j∈rem:=hj.elim (fun e=>(mem_filter.mp e).1) (fun e=>(mem_filter.mp e).1)
   have J':= (hrem j J).1
   exact ⟨(site_gap L z s hz hs false j J').trans (by norm_num),(site_gap L z s hz hs true j J').trans (by norm_num)⟩
 have om:=true_omitted_cost (c:=c) top high w hl.1 hl.2 cap neg a b
   (fun j hj=>base j (hrem j (mem_filter.mp hj).1).1)
   (fun j hj=>abs_le.mpr ⟨le_of_not_ge (mem_filter.mp hj).2,((hrem j (mem_filter.mp hj).1).2).le⟩)
   nI (fun j hj=>by rw[neg_div];exact (mem_filter.mp hj).2) d
 have e1:(∑j∈kept r L M,F j)+(∑j∈rem,F j)=∑j∈grid,F j:=sum_filter_add_sum_filter_not grid (fun j=>cut≤W j) F
 have e2:(∑j∈neg,F j)+(∑j∈cap,F j)=∑j∈rem,F j:=sum_filter_add_sum_filter_not rem (fun j=>W j≤-cut) F
 have gridB:=full_physical_grid top high lm al ah w z s hz hs c
 dsimp only at gridB;rw[univ_range] at gridB
 change _≤h*∑j∈grid,F j at gridB
 change h*(∑j∈cap,F j)+h*(∑j∈neg,F j)≤_ at om
 dsimp only;change _≤h*(∑j∈kept r L M,F j)+_
 rw[←e1,←e2,mul_add,mul_add] at gridB
 linarith only[gridB,om]
#print axioms retained_grid
end
end SphericalDesigns.Mask.Tail
