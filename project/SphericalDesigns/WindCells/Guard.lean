import SphericalDesigns.WindCells.Pair
import SphericalDesigns.WindCells.Matrix
namespace SphericalDesigns.Mask.Sample
open SphereCert.Support Finset SphericalDesigns.GramCertificate
open Coefficients.Chart (s)
def boundN(c:Bool)(i:Fin 4):ℤ:=if c then 590000 else match i.val with
 | 0=>997*160 | 1=>997*82 | 2=> -1003*194 | _=> -1003*91
noncomputable def boundR(c:Bool)(i:Fin 4):ℝ:=(boundN c i:ℝ)/1000000
def edge(z:ZBox):ℤ:=max (-z.lo) z.hi
def guard(c:Bool)(X:ZBox)(F:Nat→ZBox):Bool:=decide (∀i:Fin 4,
 (∑j:Fin 4,if i=j then 0 else edge (Mbox X F i j))+(Mbox X F i i).hi ≤(constB (boundN c i) 1000000).lo)
lemma edgeOk {b:ZBox}{a:ℝ}(h:b.Holds s a):s*|a|≤edge b:=by
 have sl:0≤(s:ℝ):=by exact_mod_cast scale_pos.le
 rw[←abs_of_nonneg sl,←abs_mul];apply abs_le.mpr
 constructor
 · have hl : -edge b ≤b.lo:=by unfold edge;omega
   exact (show -(edge b:ℝ)≤b.lo by exact_mod_cast hl).trans h.1
 · have hu:b.hi≤edge b:=le_max_right ..;exact h.2.trans (by exact_mod_cast hu)
theorem Mreal_sym (x a b p q:ℝ)(f g:Nat→ℝ)(i j:Fin 4):Mreal x a b p q f g i j=Mreal x a b p q f g j i:=by
 have ab (A:Bool→Fin 4→ℝ)(ch:Bool):partialReal x A ch i j=partialReal x A ch j i:=by unfold partialReal;ring
 have scalar:scalarReal f g i j=scalarReal f g j i:=by
  unfold scalarReal
  by_cases e:i=j
  · subst j;rfl
  · simp only[if_neg e,if_neg (Ne.symm e)]
    by_cases h : i.val%2=j.val%2
    · simp only[if_pos h,if_pos h.symm]
    · simp only[if_neg h,if_neg (Ne.symm h)]
 simp only[Mreal,fourReal,ab,scalar]
theorem dominates {R M:Fin 4→Fin 4→ℝ}(sym:∀i j,M i j=M j i)(hR:∀i j,R i j=if i=j then R i i else 0)
 (h:∀i,(∑j:Fin 4,if i=j then 0 else |M i j|)≤R i i-M i i)(v:Fin 4→ℝ):
 form M v≤form R v:=by
 let D:=fun i j=>R i j-M i j
 have rs(i j:Fin 4):R i j=R j i:=by
  by_cases e:i=j
  · subst j;rfl
  · rw[hR i j,hR j i,if_neg e,if_neg (Ne.symm e)]
 have ds(i j:Fin 4):D i j=D j i:=by dsimp[D];rw[rs i j,sym i j]
 have dom(i:Fin 4):(∑j,if i=j then 0 else |D i j|)≤D i i:=by
  convert h i using 1
  apply sum_congr rfl;intro j _
  by_cases e:i=j
  · simp only[e,ite_true]
  · simp only[D,hR i j,if_neg e,zero_sub,abs_neg]
 have z:=Local.diag_dominance D ds dom v
 have w:form D v=form R v-form M v:=by unfold D form;simp only[sub_mul,sum_sub_distrib]
 linarith only[z,w]
theorem certified_comparison(c:Bool)(X:ZBox)(F:Nat→ZBox)(ok:guard c X F=true)
 {f g:Nat→ℝ}{x a b p q:ℝ}(hf:∀i<7,(F i).Holds s (f i))(hg:∀i<7,(F i).Holds s (g i))
 (hx:X.Holds s x)(ha:ratioB.Holds s a)(hb:ratioB.Holds s b)(hp:|p|≤1)(hq:|q|≤1)(v:Fin 4→ℝ):
 form (Mreal x a b p q f g) v≤form (fun i j=>if i=j then boundR c i else 0) v:=by
 let H:=Mreal x a b p q f g
 have okB:=signed_matrix_ok hf hg hx ha hb hp hq
 have hi:=of_decide_eq_true ok
 apply dominates (Mreal_sym x a b p q f g) (by intro i j;simp) _ v
 intro i;simp only[ite_true]
 have e(j:Fin 4):(s:ℝ)*(if i=j then 0 else |H i j|)≤(↑(if i=j then (0:ℤ) else edge (Mbox X F i j)):ℝ):=by
  by_cases eq:i=j
  · simp only[eq,ite_true,mul_zero,Int.cast_zero];rfl
  · simp only[if_neg eq];exact edgeOk (okB i j)
 have m:=sum_le_sum (fun j (_:j∈(univ:Finset (Fin 4)))=>e j)
 rw[←mul_sum] at m
 have z:(∑j:Fin 4,(↑(if i=j then (0:ℤ) else edge (Mbox X F i j)):ℝ))+(↑(Mbox X F i i).hi:ℝ)
      ≤(↑(constB (boundN c i) 1000000).lo:ℝ):=by exact_mod_cast hi i
 have ub: (↑(constB (boundN c i) 1000000).lo:ℝ)≤s*boundR c i:=by
  simpa only[boundR,Int.cast_ofNat] using (put_ok (s:=s) (den:=1000000) (by decide) (boundN c i)).1
 have sp:0<(s:ℝ):=by exact_mod_cast scale_pos
 apply (mul_le_mul_iff_right₀ sp).mp
 dsimp[H] at m;rw[mul_sub]
 linarith only[m,z,ub,(okB i i).2]
#print axioms certified_comparison
end SphericalDesigns.Mask.Sample
