import SphericalDesigns.LatitudeUnblended
import SphericalDesigns.LatitudeTransitionJets
import SphericalDesigns.ConvolutionTailBudget
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 2000000
def shiftJ (f:Jets):Jets:=fun j x=>f j (x+1)
def diffJ (f:Jets):Jets:=fun j x=> f j x-shiftJ f j x
lemma shift_chain {f:Jets}(h:chain f):chain (shiftJ f):=by
  intro j x
  have u:HasDerivAt (fun z:ℝ=>z+1) 1 x:=(hasDerivAt_id x).add_const 1
  simpa only[shiftJ,Function.comp_def,one_smul] using ((h j (x+1)).scomp x u)
lemma diff_chain {f:Jets}(h:chain f):chain (diffJ f):=fun j x=>(h j x).sub (shift_chain h j x)
def middleJ (f:Jets):Jets:=fun j x=>shiftJ f j x+prodJet wJ (diffJ f) j x
lemma middle_chain {f:Jets}(h:chain f):chain (middleJ f):=fun j x=>(shift_chain h j x).add (prod_chain w_chain (diff_chain h) j x)
def pieces (f:Jets)(j:ℕ):Fin 3→ℝ→ℂ:= ![shiftJ f j,middleJ f j,f j]
lemma pieces_chain {f:Jets}(h:chain f)(i:Fin 3):chain (fun j=>pieces f j i):=by
  fin_cases i
  · exact shift_chain h
  · exact middle_chain h
  · exact h
lemma pieces_period (f:Jets)(j:ℕ)(h:j<12):glue (pieces f j):=by
  have z:prodJet wJ (diffJ f) j (-(1/20))=0:=by
    unfold prodJet;apply sum_eq_zero;intro i hi;rw[(endpoints i (by have:=mem_range.mp hi;omega)).1];ring
  have e:prodJet wJ (diffJ f) j (1/20)=diffJ f j (1/20):=by
    unfold prodJet;rw[sum_eq_single 0]
    · rw[(endpoints 0 (by decide)).2];simp
    · intro i hi h0;rw[(endpoints i (by have:=mem_range.mp hi;omega)).2,if_neg h0];ring
    · simp
  change shiftJ f j (-(1/20))=middleJ f j (-(1/20)) ∧ middleJ f j (1/20)=f j (1/20) ∧ f j (-(1/2)+1)=f j (1/2)
  unfold middleJ;rw[z,e];simp[diffJ];norm_num
lemma w_blend {x:ℝ}(h:x∈Icc (-(1/20):ℝ) (1/20)):wR 0 x=blend x:=by
  exact (step_middle (x:=10*x+1/2) (by linarith[h.1]) (by linarith[h.2])).symm
lemma piece_identity (s:Bool)(n:ℕ)(a:ℝ)(i:Fin 3){x:ℝ}(h:x∈Icc (knots i).1 (knots i).2):
    pieces (atJet s n a) 0 i x=component s (kernelPair a x (source n)):=by
  have cp(w:ℝ)(v q:ℂ × ℂ):component s (combine w v q)=(w:ℂ)*component s v+(1-w:ℝ)*component s q:=by cases s <;>rfl
  unfold kernelPair;rw[cp];fin_cases i
  · change atJet s n a 0 (x+1)=_;rw[base_ident,blend_low h.2];norm_num
  · change shiftJ _ 0 x + prodJet _ _ 0 x=_
    rw[zero_prod];unfold diffJ shiftJ wJ
    rw[w_blend h,base_ident,base_ident];push_cast;ring
  · change atJet s n a 0 x=_;rw[base_ident,blend_high h.1];norm_num
def actualCoefficient (s:Bool)(n:ℕ)(a:ℝ)(l:ℤ):ℂ:=
    coef l (-(1/2)) (1/2) (fun x=>component s (kernelPair a x (source n)))
lemma source_piece_coefficient (s:Bool)(n:ℕ)(a:ℝ)(l:ℤ):
    actualCoefficient s n a l=combined l (pieces (atJet s n a) 0):=by
  let f:=atJet s n a
  let G:=fun x=>component s (kernelPair a x (source n))*phase l x
  have eqi (i:Fin 3):Set.EqOn G (fun x=>pieces f 0 i x*phase l x) (uIcc (knots i).1 (knots i).2):=by
    intro x hx
    have ke:(knots i).1≤(knots i).2:=by fin_cases i <;>norm_num[knots]
    rw[uIcc_of_le ke] at hx
    exact congrArg (·*phase l x) (piece_identity s n a i hx).symm
  have ti(i:Fin 3):IntervalIntegrable G volume (knots i).1 (knots i).2:=by
    have hh:=((Differentiable.continuous (fun x=>(pieces_chain (at_chain s n a) i 0 x).differentiableAt)).mul (phase_cont l)).intervalIntegrable (μ:=volume) (knots i).1 (knots i).2
    exact hh.congr ((eqi i).symm.mono uIoc_subset_uIcc)
  have one(i:Fin 3):(∫x in (knots i).1..(knots i).2,G x)=coef l (knots i).1 (knots i).2 (pieces f 0 i):=by
    apply intervalIntegral.integral_congr;exact eqi i
  change (∫x in (-(1/2):ℝ)..1/2,G x)=_
  have p0:=ti 0;have p1:=ti 1;have p2:=ti 2
  change IntervalIntegrable G volume (-(1/2)) (-(1/20)) at p0
  change IntervalIntegrable G volume (-(1/20)) (1/20) at p1
  change IntervalIntegrable G volume (1/20) (1/2) at p2
  rw[←intervalIntegral.integral_add_adjacent_intervals (p0.trans p1) p2,←intervalIntegral.integral_add_adjacent_intervals p0 p1]
  exact congrArg₂ (·+·) (congrArg₂ (·+·) (one 0) (one 1)) (one 2)
end
end SphericalDesigns.Construction.Latitude.Kernel
