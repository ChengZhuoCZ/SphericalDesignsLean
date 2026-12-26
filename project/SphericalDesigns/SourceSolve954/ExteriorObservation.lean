import SphericalDesigns.SourceSolve954.ExteriorCharacter
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Full EndpointMatrix
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 650000
lemma hit_residue(i j:Node)(k:ℤ):
 ((negbin i-k)%1009).toNat=site j ↔ hits i j k:=by
 have h:=negbin_congr i
 have a:=smax j
 unfold hits;rw[p_id]
 omega
lemma lift_selection(i j:Node)(k:ℤ)(c:Bool):
 lookupN (negbin i) c k=some j ↔ sector j=c ∧ hits i j k:=by
 unfold lookupN
 dsimp only
 split_ifs with q
 · rw[Option.some.injEq,←hit_residue]
   let p:Fin (middle 4+250):=⟨_,q⟩
   have w:=given_inverse c p
   change given c p=j ↔ _
   constructor
   · rintro rfl;exact ⟨w.1,w.2.symm⟩
   · rintro ⟨e,z⟩;exact distinct_coords _ _ (w.1.trans e.symm) (w.2.trans z)
 · rw[←hit_residue];constructor
   · simp
   · rintro ⟨_,z⟩;exact False.elim (q (z ▸ site_lt j))
private lemma oneOption {α:Type*} [Fintype α] [DecidableEq α](o:Option α)(f:α→ℝ):
 (match o with | none=> (0:ℂ) | some j=> (f j:ℂ)).re=
 ∑j:α,if o=some j then f j else 0:=by
 cases o with
 | none=>simp only[reduceCtorEq,ite_false,sum_const_zero,Complex.zero_re]
 | some a=>simp only[Option.some.injEq,sum_ite_eq,mem_univ,ite_true,Complex.ofReal_re]
private lemma optionSelect {α:Type*} [Fintype α] [DecidableEq α]
 (o:Option α)(f:α→ℝ)(P:α→Prop)[DecidablePred P]
 (hp:∀j,o=some j ↔ P j):
 (match o with | none=> (0:ℂ) | some j=> (f j:ℂ)).re=
 ∑j:α,if P j then f j else 0:=by
 apply (oneOption o f).trans
 apply sum_congr rfl;intro j _
 by_cases e:o=some j
 · rw[if_pos e,if_pos ((hp j).mp e)]
 · rw[if_neg e,if_neg (fun t=>e ((hp j).mpr t))]
lemma lift_sum(i:Node)(k:ℤ)(v:Node→ℝ)(c:Bool):
 (liftInput (negbin i) v c k).re=
 ∑j:Node,if sector j=c ∧ hits i j k then sgn j*v j else 0:=by
 have H:=optionSelect (lookupN (negbin i) c k) (fun (j:Node)=>sgn j*v j)
     (fun j=>sector j=c ∧ hits i j k) (fun j=>lift_selection i j k c)
 unfold liftInput
 cases e:lookupN (negbin i) c k with
 | none=>simpa only[e] using H
 | some j=>simpa only[e] using H
private lemma real_lift(row:ℤ)(k:ℤ)(v:Node→ℝ)(c:Bool):
 (liftInput row v c k).im=0:=by unfold liftInput;split <;>simp
private lemma summand(i j:Node):
 Summable (genuinePart 4 i j):=by
 apply Summable.of_norm_bounded (genuine_ac (sector i) (sector j))
 intro k;unfold genuinePart
 split
 · rw[Real.norm_eq_abs,abs_mul,abs_mul,abs_sgn,abs_sgn,one_mul,one_mul]
   exact Complex.abs_re_le_norm _
 · simp
private lemma summAct(r c:Bool)(v:Node→ℝ)(i:Node):
 Summable (fun k:ℤ=>genuine r c k*liftInput (negbin i) v c k):=by
 apply Summable.of_norm_bounded ((genuine_ac r c).mul_right ‖v‖)
 intro k;rw[norm_mul];exact mul_le_mul_of_nonneg_left (lift_bound ..) (norm_nonneg _)
lemma one_term(i:Node)(k:ℤ)(v:Node→ℝ):
 sgn i*((genuine (sector i) true k*liftInput (negbin i) v true k).re+
  (genuine (sector i) false k*liftInput (negbin i) v false k).re)=
  ∑j:Node,genuinePart 4 i j k*v j:=by
 simp only[Complex.mul_re,real_lift,mul_zero,sub_zero,lift_sum,mul_add,mul_sum,←sum_add_distrib]
 apply sum_congr rfl;intro j _
 unfold genuinePart realCoef actualCoef genuine
 cases s:sector j <;>by_cases e:hits i j k <;>simp only[s,e,and_true,and_false,
   Bool.false_eq_true,reduceCtorEq,ite_true,ite_false,mul_zero,zero_add,add_zero,zero_mul] <;>ring
/-- The infinite-period exterior value produced by the two signed input
sectors is exactly the physical reflection matrix already inverted. -/
theorem body_at_exterior(i:Node)(v:Node→ℝ):
 sgn i*(body (sector i) (negbin i) v).re=op (physicalA 4) v i:=by
 let f(c:Bool)(k:ℤ):ℂ:=genuine (sector i) c k*liftInput (negbin i) v c k
 have a(c:Bool):Summable (f c):=summAct .. 
 have u:=((a true).hasSum.add (a false).hasSum).mapL Complex.reCLM
 have uh:=u.mul_left (sgn i)
 have L:=hasSum_sum (s:=univ) (fun j _=>((summand i j).hasSum.mul_right (v j)))
 have M:HasSum (fun k:ℤ=>∑j:Node,genuinePart 4 i j k*v j) (sgn i*(body (sector i) (negbin i) v).re):=by
  apply uh.congr_fun
  intro k;symm;change sgn i*((f true k+f false k).re)=_
  rw[Complex.add_re];exact one_term .. 
 exact M.unique L
#print axioms body_at_exterior
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
