import SphericalDesigns.LatitudeGridCells
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real SphereCert.Support
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 2000000
def atom (r c:Bool)(a x:ℝ):ℝ:=if r=c then Real.sin (a*(x-1/2))
  else if r then 2*(Real.cos (a*(x-1/2))-Real.cos (a/2)) else (Real.cos (a*(x-1/2))+Real.cos (a/2))/2
def parityI(r c:Bool):ℂ:=if r=c then 1 else I
def phiP(x:ℝ):ℂ:=Complex.exp (-((π*x:ℝ):ℂ)*I)
theorem phi_shift(x:ℝ):phiP (x+1)= -phiP x:=by
  unfold phiP;rw[show -((π*(x+1):ℝ):ℂ)*I= -((π*x:ℝ):ℂ)*I+ -((π:ℝ):ℂ)*I by push_cast;ring,Complex.exp_add]
  rw[show -(π:ℂ)*I=-(π*I) by ring,Complex.exp_neg,Complex.exp_pi_mul_I];ring
theorem external_atom (r c:Bool)(a x:ℝ)(dd:Real.sin (a/2)≠0): exteriorActual r c a x=
  parityI r c *(phiP x*((atom r c a x/Real.sin (a/2):ℝ):ℂ)):=by
  rw[←exterior_ident r c a x dd];unfold exteriorJet;rw[zero_prod];unfold mixJ;rw[wave_zero];unfold exponentialJet
  cases r <;>cases c <;>simp only[atom,parityI,amplC,biasC,decide_true,decide_false,Bool.false_eq_true,reduceCtorEq,ite_false,ite_true,trigFn,pow_zero,one_mul,sub_zero,zero_mul,mul_zero,add_zero,zero_add,Complex.ofReal_zero,Complex.exp_zero,mul_one,neg_mul,Complex.ofReal_neg,phiP] <;>push_cast <;>ring
def srcReal (r c:Bool)(a x:ℝ):ℝ:=(Latitude.blend x*atom r c a x - (1-Latitude.blend x)*atom r c a (x+1))/Real.sin (a/2)
theorem external_sample (r c:Bool)(a x:ℝ)(dd:Real.sin (a/2)≠0):
 Operator.blendF (exteriorActual r c a) x=parityI r c*((srcReal r c a x:ℂ)*phiP x):=by
 unfold Operator.blendF srcReal;rw[external_atom r c a x dd,external_atom r c a (x+1) dd,phi_shift];push_cast;ring
def subB(u v:ZBox):ZBox:=plusB u (negB v)
lemma sub_ok {q:ℤ}{x y:ℝ}{u v:ZBox}(h:u.Holds q x)(k:v.Holds q y):(subB u v).Holds q (x-y):=by
  simpa only[subB,sub_eq_add_neg] using plusB_sound h (negB_sound k)
def denCell(a:ℚ):ZBox:=(rationalTrig (a/2)).1
def atomB (r c:Bool)(a x:ℚ):ZBox:=
  let f:=rationalTrig (a*(x-1/2))
  let C:=(rationalTrig (a/2)).2
  if r=c then f.1 else if r then intMulB (subB f.2 C) 2 else divPos (plusB f.2 C) 2
lemma atom_ok (r c:Bool)(a x:ℚ)(hu:|((a*(x-1/2):ℚ):ℝ)|≤4)(hh:|((a/2:ℚ):ℝ)|≤4):
    (atomB r c a x).Holds B (atom r c a x):=by
  obtain ⟨fs,fc⟩:=rational_ok hu;obtain ⟨_,cc⟩:=rational_ok hh
  push_cast at fs fc cc
  unfold atomB atom
  split_ifs
  · exact fs
  · simpa only[Int.cast_ofNat,mul_comm _ (2:ℝ)] using intMulB_sound 2 (sub_ok fc cc)
  · exact divPos_sound (by decide : 0<(2:ℤ)) (plusB_sound fc cc)
def principalB (r c:Bool)(a x:ℚ):ZBox:=
  let d:=invPosB B (denCell a)
  let A:=mulOut B (rq (qblend x)) (atomB r c a x)
  let C:=mulOut B (rq (1-qblend x)) (atomB r c a (x+1))
  mulOut B (subB A C) d
def extCell (r c:Bool)(a x:ℚ):Box:=
  if r=c then realScale (principalB r c a x) (phaseCell x)
  else iScale (principalB r c a x) (phaseCell x)
theorem cell_ok (r c:Bool)(a x:ℚ)(ap:0<(a:ℝ))(au:(a:ℝ)≤106/100)
   (lo:-(1/2:ℝ)≤x)(hi:(x:ℝ)≤1/2)(dpos:0<(denCell a).lo):
   Holds B (extCell r c a x) (Operator.blendF (exteriorActual r c a) x):=by
  have m:|((a*(x-1/2):ℚ):ℝ)|≤4:=by push_cast;apply abs_le.mpr;constructor <;>nlinarith only[ap,au,lo,hi,mul_le_mul_of_nonneg_left lo ap.le,mul_le_mul_of_nonneg_left hi ap.le]
  have m':|((a*((x+1)-1/2):ℚ):ℝ)|≤4:=by push_cast;apply abs_le.mpr;constructor <;>nlinarith only[ap,au,lo,hi,mul_le_mul_of_nonneg_left lo ap.le,mul_le_mul_of_nonneg_left hi ap.le]
  have h:|((a/2:ℚ):ℝ)|≤4:=by push_cast;rw[abs_of_nonneg (by positivity)];linarith
  have q:=atom_ok r c a x m h;have z:=atom_ok r c a (x+1) m' h
  push_cast at z
  have j:=rq_sound (qblend x);rw[qblend_eq] at j
  have k:=rq_sound (1-qblend x);push_cast at k;rw[qblend_eq] at k
  have b:=sub_ok (mulOut_sound bpos j q) (mulOut_sound bpos k z)
  have dH:(denCell a).Holds B (Real.sin ((a:ℝ)/2)):=by simpa only[Rat.cast_div,Rat.cast_ofNat] using (rational_ok h).1
  have d:=invPosB_sound bpos dpos dH
  have s:(principalB r c a x).Holds B (srcReal r c a x):=by simpa only[principalB,srcReal,mul_one_div] using mulOut_sound bpos b d
  have pr:|π*(x:ℝ)|≤4:=by rw[abs_mul,abs_of_pos pi_pos];have am:|(x:ℝ)|≤1/2:=abs_le.mpr ⟨lo,hi⟩;have b:=mul_le_mul_of_nonneg_left am pi_pos.le;linarith[pi_lt_four]
  have dg:(0:ℝ)<(denCell a).lo:=by exact_mod_cast dpos
  have z0:0<Real.sin ((a:ℝ)/2):=(mul_pos_iff_of_pos_left (show (0:ℝ)<B by exact_mod_cast bpos)).mp (dg.trans_le dH.1)
  rw[external_sample r c a x z0.ne'];unfold extCell parityI
  split_ifs
  · simpa only[one_mul] using realScale_ok s (phase_ok pr)
  · exact iScale_ok s (phase_ok pr)
end
end SphericalDesigns.Construction.BoxFFT
