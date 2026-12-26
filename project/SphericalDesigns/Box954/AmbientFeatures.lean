import SphericalDesigns.UniformProduct
import Mathlib.Analysis.Calculus.ContDiff.WithLp
open scoped RealInnerProductSpace
namespace SphericalDesigns.Polar
open Finset Real
noncomputable section
set_option maxHeartbeats 650000
/-- Polynomial extension uses exactly the (normalized) real and imaginary
solid harmonics already tested on the physical sphere. -/
def ambientMode (l m:ℕ)(a:Ambient):ℂ:=
 solidMode l m ((a 0:ℂ)+Complex.I*(a 1:ℂ)) (a 2)
def ambientR (l:ℕ)(i:HarmIdx l)(a:Ambient):ℝ:=match i with
 | .inl _ =>waveNorm 0 l*(ambientMode l 0 a).re
 | .inr ⟨j,b⟩=>sqrt 2*waveNorm (j.val+1) (l-(j.val+1))*
   (if b then (ambientMode l (j.val+1) a).im else (ambientMode l (j.val+1) a).re)
def ambientRows(t:ℕ)(a:Ambient):FullRows t:=
 WithLp.toLp 2 (fun i=>ambientR (i.1.val+1) i.2 a/scaleEig (i.1.val+1))
lemma same_rows (p:Sphere2)(t:ℕ):ambientRows t p.val=scaledRows t p:=by
 ext i;rcases i with ⟨d,⟨⟩|⟨m,b⟩⟩ <;>rfl
lemma smooth_mode(l m:ℕ):ContDiff ℝ 2 (ambientMode l m):=by
 have co(i:Fin 3):ContDiff ℝ 2 (fun a:Ambient=>(a i:ℂ)):=
  Complex.ofRealCLM.contDiff.comp ((EuclideanSpace.proj (𝕜:=ℝ) i).contDiff)
 unfold ambientMode solidMode
 refine ((co 0).add (contDiff_const.mul (co 1))).pow m |>.mul ?_
 generalize legD m l=P
 induction P using Polynomial.induction_on' with
 | add _ _ h k => simpa only[Polynomial.eval_add] using h.add k
 | monomial n c => simpa only[Polynomial.eval_monomial] using (contDiff_const (c:=c)).mul ((co 2).pow n)
lemma smooth_rows(t:ℕ):ContDiff ℝ 2 (ambientRows t):=by
 apply (contDiff_piLp 2).mpr;intro i
 rcases i with ⟨j,⟨⟩|⟨m,b⟩⟩
 · apply ContDiff.div_const;exact contDiff_const.mul (Complex.reCLM.contDiff.comp (smooth_mode _ _))
 · cases b
   · apply ContDiff.div_const;exact contDiff_const.mul (Complex.reCLM.contDiff.comp (smooth_mode _ _))
   · apply ContDiff.div_const;exact contDiff_const.mul (Complex.imCLM.contDiff.comp (smooth_mode _ _))
/-- Genuine linear differential in an actual tangent vector, including zero,
and no arbitrary "frame" or derivative data as hypotheses. -/
def trueLinear(t:ℕ)(p:Sphere2):Ambient→L[ℝ]FullRows t:=fderiv ℝ (ambientRows t) p.val
theorem linear_taylor(t:ℕ)(p:Sphere2)(w:Ambient)(h:⟪p.val,w⟫=0):
 ‖scaledRows t (exponential p w h)-scaledRows t p-trueLinear t p w‖ ≤
   sqrt 3/8*(((t:ℝ)+1)*‖w‖)^2:=by
 by_cases z:w=0
 · subst w;simp [exponential_initial]
 let F:=moveFrame p w h z
 let v:=((t:ℝ)+1)*‖w‖
 have sv:scaleL t v=‖w‖:=by unfold scaleL v;field_simp
 have f0:F.circle 0=p:=by apply Subtype.ext;simp [F,moveFrame,Frame.circle,Frame.atAmbient]
 have f1:F.circle ‖w‖=exponential p w h:=(exponential_eq_circle p w h z).symm
 have hp:F.atAmbient (‖w‖*0)=p.val:=by simp [F,moveFrame,Frame.atAmbient]
 have d:HasDerivAt (fun s:ℝ=>F.atAmbient (‖w‖*s)) w 0:=by
   have arg:HasDerivAt (fun s:ℝ=>‖w‖*s) ‖w‖ 0:=by simpa using (hasDerivAt_id (0:ℝ)).const_mul ‖w‖
   have a:=((Real.hasDerivAt_cos _).comp 0 arg).smul_const F.a.val
   have b:=((Real.hasDerivAt_sin _).comp 0 arg).smul_const F.b.val
   simpa [Frame.atAmbient,Function.comp_def,F,moveFrame,smul_smul,norm_ne_zero_iff.mpr z] using a.add b
 have dr:=((smooth_rows t).differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt 0 d
 have eq:(fun s:ℝ=>ambientRows t (F.atAmbient (‖w‖*s)))=curveRows F t 0 v:=by
   funext s;rw[curveRows_eq,sv,add_zero,←same_rows];rfl
 change HasDerivAt (fun s:ℝ=>ambientRows t (F.atAmbient (‖w‖*s))) _ 0 at dr
 rw[eq,hp] at dr
 have idd:(curveRowsD F t 0 v 0)=trueLinear t p w:=(curveRowsDerivs F t 0 v 0).1.unique dr
 have taylor:=true_Taylor_node F t 0 v
 rw[curveRows_eq,curveRows_eq,sv,mul_one,mul_zero,add_zero,add_zero,f0,f1,idd] at taylor
 exact taylor
#print axioms linear_taylor
end
end SphericalDesigns.Polar
