import SphericalDesigns.LatitudeTauGrid
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real SphereCert.Support
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1500000
def tc(s:Bool)(x:ℝ):ℝ:=if s then Real.sin x else Real.cos x
def tcB(s:Bool)(x:ℚ):ZBox:=if s then (rationalTrig x).1 else (rationalTrig x).2
theorem tc_ok (s:Bool)(x:ℚ)(hu:|(x:ℝ)|≤4):(tcB s x).Holds B (tc s x):=by
  cases s <;>simp only[tcB,tc,Bool.false_eq_true,ite_false,ite_true];exact (rational_ok hu).2;exact (rational_ok hu).1
def massBody (s:Bool)(a h u:ℝ):ℂ:=
    (h/Real.sin (a/2):ℝ)*basePref s*
      (((Real.cos (a*(u-1)/2)*tc s (a*u/2):ℝ):ℂ)*tauFun (u-1)-
      ((Real.cos (a*u/2)*tc s (a*(u-1)/2):ℝ):ℂ)*tauFun u)
theorem massBody_ident (s:Bool){a:ℝ}(pa:0<a)(h u:ℝ):massBody s a h u=component s (Latitude.pairAt a u (massSource a h)):=by
  rw[←mass_ident s pa h u]
  unfold massJet mixJ innerM
  repeat rw[zero_prod]
  simp only[tau_zero,wave_zero,sub_zero];cases s <;>simp only[massBody,tc,trigFn,basePref,Bool.false_eq_true,ite_false,ite_true]
  all_goals push_cast;ring_nf
def cmneg(u:Box):Box:=⟨negB u.re,negB u.im⟩
lemma cmneg_ok {u:Box}{z:ℂ}(hu:Holds B u z):Holds B (cmneg u) (-z):=⟨negB_sound hu.1,negB_sound hu.2⟩
def prodTerm (s:Bool)(a x:ℚ)(j k:ℤ):Box:=
  let t:=mulOut B (tcB false (a*(x+j)/2)) (tcB s (a*(x+k)/2))
  realScale t (tauCell x j)
lemma prod_ok (s:Bool)(a x:ℚ)(j k:ℤ)(cap:|π*(2*(x:ℝ))|≤4)
  (hz:|((a*(x+j)/2:ℚ):ℝ)|≤4)(hw:|((a*(x+k)/2:ℚ):ℝ)|≤4):
  Holds B (prodTerm s a x j k) (((Real.cos ((a:ℝ)*(x+j)/2)*tc s ((a:ℝ)*(x+k)/2):ℝ):ℂ)*tauFun ((x:ℝ)+j)):=by
  have h:=tc_ok false _ hz
  have w:=tc_ok s _ hw;push_cast at h w
  exact realScale_ok (mulOut_sound bpos h w) (tauCell_ok x j cap)
def cmI(u:Box):Box:=⟨negB u.im,u.re⟩
lemma cmI_ok {u:Box}{z:ℂ}(hu:Holds B u z):Holds B (cmI u) (I*z):=by
  simpa[Holds,Complex.mul_re,Complex.mul_im,cmI] using And.intro (negB_sound hu.2) hu.1
def massCellPart (s:Bool)(a x:ℚ)(h:ZBox)(n:ℤ):Box:=
 let base:=addB (prodTerm s a x (n-1) n) (cmneg (prodTerm s a x n (n-1)))
 let d:=mulOut B h (invPosB B (denCell a))
 if s then realScale d base else cmI (realScale (divPos d 2) base)
theorem massCellPart_ok (s:Bool)(a x:ℚ){h:ℝ}{hb:ZBox}(hh:hb.Holds B h)(n:ℤ)
 (cap:|π*(2*(x:ℝ))|≤4)(ha:|((a/2:ℚ):ℝ)|≤4)(dpos:0<(denCell a).lo)
 (hz:|((a*(x+(n-1:ℤ))/2:ℚ):ℝ)|≤4)(hw:|((a*(x+n)/2:ℚ):ℝ)|≤4):
 Holds B (massCellPart s a x hb n) (massBody s a h ((x:ℝ)+n)):=by
  have q:=prod_ok s a x (n-1) n cap hz hw;have v:=prod_ok s a x n (n-1) cap hw hz
  have base:=hadd q (cmneg_ok v)
  have den:(denCell a).Holds B (Real.sin ((a:ℝ)/2)):=by simpa using (rational_ok ha).1
  have d:=mulOut_sound bpos hh (invPosB_sound bpos dpos den)
  have arg:((x:ℝ)+((n-1:ℤ):ℝ))=((x:ℝ)+n)-1:=by push_cast;ring
  rw[arg] at base
  unfold massCellPart massBody
  cases s
  · simp only[Bool.false_eq_true,ite_false,basePref]
    convert cmI_ok (realScale_ok (divPos_sound (by decide:0<(2:ℤ)) d) base) using 1;push_cast;ring
  · simp only[ite_true,basePref,mul_one]
    convert realScale_ok d base using 1;push_cast;ring
end
end SphericalDesigns.Construction.BoxFFT
