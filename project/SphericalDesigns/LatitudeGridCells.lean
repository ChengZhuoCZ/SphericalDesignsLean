import SphericalDesigns.LatitudeFFTArithmetic
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real SphereCert.Support
open Latitude
noncomputable section
set_option maxHeartbeats 1600000
def rq (r:ℚ):ZBox:=divPos ⟨B*r.num,B*r.num⟩ (r.den:ℤ)
theorem rq_sound (r:ℚ):(rq r).Holds B (r:ℝ):=by
  have h:(⟨B*r.num,B*r.num⟩:ZBox).Holds B (r.num:ℝ):=by simp[ZBox.Holds]
  have d:(0:ℤ)<r.den:=by exact_mod_cast r.den_pos
  have u:=divPos_sound d h;simpa only[Int.cast_natCast,Rat.cast_def] using u
def qprefix(x:ℚ):ℚ:=x^12*(1352078-13728792*x+63740820*x^2-178474296*x^3+334639305*x^4-440936496*x^5+
             416440024*x^6-281801520*x^7+133855722*x^8-42493880*x^9+8112468*x^10-705432*x^11)
def qblend (x:ℚ):ℚ:=if x≤ -(1/20) then 0 else if 1/20≤x then 1 else qprefix (10*x+1/2)
theorem qblend_eq (x:ℚ):((qblend x:ℚ):ℝ)=Latitude.blend x:=by
  unfold qblend
  by_cases lo:x≤ -(1/20)
  · rw[if_pos lo,blend_low (by simpa using (Rat.cast_le (K:=ℝ)).mpr lo)];simp
  rw[if_neg lo];by_cases hi:1/20≤x
  · rw[if_pos hi,blend_high (by simpa using (Rat.cast_le (K:=ℝ)).mpr hi)];simp
  rw[if_neg hi];have ml:-(1/20:ℝ)<(x:ℝ):=by simpa using (Rat.cast_lt (K:=ℝ)).mpr (lt_of_not_ge lo)
  have mu:(x:ℝ)<1/20:=by simpa using (Rat.cast_lt (K:=ℝ)).mpr (lt_of_not_ge hi)
  unfold Latitude.blend;rw[step_middle (by linarith) (by linarith)];unfold pref Q qprefix;push_cast;ring
def signedTr (side:Ordering)(a:ZBox):ZBox×ZBox:=
  match side with
  | .lt => let z:=trig30 (negB a); (negB z.1,z.2)
  | .eq => (⟨0,0⟩,⟨B,B⟩)
  | .gt => trig30 a
theorem tpos {a:ZBox}{x:ℝ}(ha:a.Holds B x)(hp:0<x)(hu:x≤4):
  (trig30 a).1.Holds B (sin x) ∧ (trig30 a).2.Holds B (cos x):=by
  have q:=verifiedTrig (b:=precision) (n:=39) (by decide) ha hp hu (by decide)
  simpa only[trig30,trigScan_eq] using q
theorem signed_ok {a:ZBox}{x:ℝ}(ha:a.Holds B x)(b:Ordering)
   (sign:match b with | .lt=>x<0 | .eq=>x=0 | .gt=>0<x)(hu:|x|≤4):
  (signedTr b a).1.Holds B (sin x) ∧ (signedTr b a).2.Holds B (cos x):=by
  cases b with
  | lt=>have v:=tpos (negB_sound ha) (by simpa using sign) (by linarith[(abs_le.mp hu).1])
        simpa[signedTr] using And.intro (negB_sound v.1) v.2
  | eq=>change x=0 at sign;subst x;simp[signedTr,ZBox.Holds]
  | gt=>exact tpos ha sign (abs_le.mp hu).2
def rs (x:ℚ):Ordering:=if x<0 then .lt else if x=0 then .eq else .gt
def rationalTrig (x:ℚ):ZBox×ZBox:=signedTr (rs x) (rq x)
def piTrig (x:ℚ):ZBox×ZBox:=signedTr (rs x) (mulOut B piCell (rq x))
private theorem sign_of_rat (x:ℚ){c:ℝ}(pos:0<c):
   (match rs x with | .lt=>c*(x:ℝ)<0 | .eq=>c*(x:ℝ)=0 | .gt=>0<c*(x:ℝ)):=by
  unfold rs;split_ifs with hn hz
  · exact mul_neg_of_pos_of_neg pos (by exact_mod_cast hn)
  · rw[hz];simp
  · exact mul_pos pos (by exact_mod_cast (lt_of_le_of_ne (le_of_not_gt hn) (Ne.symm hz)))
theorem rational_ok {x:ℚ}(hu:|(x:ℝ)|≤4):
  (rationalTrig x).1.Holds B (sin x) ∧ (rationalTrig x).2.Holds B (cos x):=by
  apply signed_ok (rq_sound x) (rs x) _ hu
  have z:=sign_of_rat x (c:=1) zero_lt_one;cases hh:rs x <;>simp_all [hh]
theorem pi_trig_ok {x:ℚ}(hu:|π*(x:ℝ)|≤4):
  (piTrig x).1.Holds B (sin (π*x)) ∧ (piTrig x).2.Holds B (cos (π*x)):=signed_ok (mulOut_sound bpos pih (rq_sound x)) (rs x) (sign_of_rat x pi_pos) hu
def realScale (a:ZBox)(z:Box):Box:=⟨mulOut B a z.re,mulOut B a z.im⟩
theorem realScale_ok {a:ZBox}{z:Box}{x:ℝ}{w:ℂ}(ha:a.Holds B x)(hz:Holds B z w):
    Holds B (realScale a z) ((x:ℂ)*w):=by
  constructor
  · simpa[Complex.mul_re] using mulOut_sound bpos ha hz.1
  · simpa[Complex.mul_im] using mulOut_sound bpos ha hz.2
def iScale (a:ZBox)(z:Box):Box:=⟨negB (mulOut B a z.im),mulOut B a z.re⟩
theorem iScale_ok {a:ZBox}{z:Box}{x:ℝ}{w:ℂ}(ha:a.Holds B x)(hz:Holds B z w):
    Holds B (iScale a z) (I*((x:ℂ)*w)):=by
  obtain ⟨u,v⟩:=realScale_ok ha hz
  constructor
  · simpa[realScale,Complex.mul_re,Complex.mul_im] using negB_sound v
  · simpa[realScale,Complex.mul_im,Complex.mul_re] using u
def phaseCell(x:ℚ):Box:=⟨(piTrig x).2,negB (piTrig x).1⟩
theorem phase_ok {x:ℚ}(hu:|π*(x:ℝ)|≤4):Holds B (phaseCell x) (Complex.exp (-((π*(x:ℝ):ℝ):ℂ)*I)):=by
  obtain ⟨u,v⟩:=pi_trig_ok hu
  unfold Holds phaseCell;rw[Complex.exp_mul_I];simp only[Complex.cos_neg,Complex.sin_neg,←Complex.ofReal_cos,←Complex.ofReal_sin,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,Complex.neg_re,Complex.neg_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_im,Complex.I_re,mul_one,mul_zero,sub_zero,zero_add,add_zero,neg_zero];exact ⟨v,negB_sound u⟩
end
end SphericalDesigns.Construction.BoxFFT
