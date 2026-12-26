import SphericalDesigns.LatitudeDFTData
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real SphereCert.Support
open Latitude.Kernel MeasureTheory
noncomputable section
set_option maxHeartbeats 1800000
lemma trueTauZero : tauFun 0=1:=by simp[tauFun]
/-- The periodic numerator of the exact integral is shared among all integer
aliases. No assumption on a separately approximated sinc function. -/
theorem trueTau {x:ℝ}(n:ℤ)(nz:x+(n:ℝ)≠0):
 tauFun (x+n)=(((1/(2*(x+n))/π:ℝ):ℂ))*
    ((Real.sin (π*(2*x)):ℂ)+((1-Real.cos (π*(2*x)):ℝ):ℂ)*I):=by
 let y:=x+(n:ℝ)
 have yn:(y:ℂ)≠0:=by exact_mod_cast nz
 have c:((2*π*y:ℝ):ℂ)*I≠0:=by push_cast;exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (by exact_mod_cast pi_ne_zero)) yn) I_ne_zero
 have e:tauFun y=(Complex.exp (((2*π*y:ℝ):ℂ)*I)-1)/(((2*π*y:ℝ):ℂ)*I):=by
   let c':ℂ:=((2*π*y:ℝ):ℂ)*I
   calc
    tauFun y = ∫ t in (0:ℝ)..1,Complex.exp (c'*(t:ℂ)) := by
      unfold tauFun;apply intervalIntegral.integral_congr;intro t _
      apply congrArg Complex.exp;dsimp only[c'];push_cast;ring
    _ = _ := by rw[integral_exp_mul_complex (c:=c') c];norm_num only[Complex.ofReal_one,Complex.ofReal_zero,mul_one,mul_zero,Complex.exp_zero];rfl
 have ph:Complex.exp (((2*π*y:ℝ):ℂ)*I)=Complex.exp (((π*(2*x):ℝ):ℂ)*I):=by
   rw[show (((2*π*y:ℝ):ℂ)*I)=(((π*(2*x):ℝ):ℂ)*I)+(n:ℂ)*(2*(π:ℂ)*I) by dsimp[y];push_cast;ring,Complex.exp_add,Complex.exp_int_mul_two_pi_mul_I,mul_one]
 change tauFun y=_
 rw[e,ph,Complex.exp_mul_I]
 change _=((1/(2*y)/π:ℝ):ℂ)*_
 simp only[←Complex.ofReal_cos,←Complex.ofReal_sin]
 push_cast;field_simp [yn,(show (π:ℂ)≠0 by exact_mod_cast pi_ne_zero),I_ne_zero]
 ring_nf
 simp[Complex.I_sq];ring
def tauCell (x:ℚ)(n:ℤ):Box:=
 if x+n=0 then oneB else
 let z:=piTrig (2*x)
 let den:=mulOut B (rq (1/(2*(x+n)))) (invPosB B piCell)
 realScale den ⟨z.1,subB ⟨B,B⟩ z.2⟩
theorem tauCell_ok (x:ℚ)(n:ℤ)(cap:|π*(2*(x:ℝ))|≤4):Holds B (tauCell x n) (tauFun ((x:ℝ)+n)):=by
 unfold tauCell
 split_ifs with h
 · have eq:((x:ℝ)+(n:ℝ))=0:=by exact_mod_cast h
   rw[eq,trueTauZero];exact one_ok
 · have nz:(x:ℝ)+(n:ℝ)≠0:=by exact_mod_cast h
   rw[trueTau n nz]
   apply realScale_ok
   · have den:=invPosB_sound bpos (by decide:0<piCell.lo) pih
     have num:=rq_sound (1/(2*(x+(n:ℚ))));push_cast at num
     simpa only [div_eq_mul_inv,one_mul] using mulOut_sound bpos num den
   · have sn:=pi_trig_ok (x:=2*x) (by simpa using cap);push_cast at sn
     change (piTrig (2*x)).1.Holds B _ ∧ (subB _ _).Holds B _
     have one:(⟨B,B⟩:ZBox).Holds B 1:=by simp[ZBox.Holds]
     simp only[Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,Complex.ofReal_im,mul_zero,mul_one,sub_zero,add_zero,zero_add]
     exact And.intro sn.1 (sub_ok one sn.2)
end
end SphericalDesigns.Construction.BoxFFT
