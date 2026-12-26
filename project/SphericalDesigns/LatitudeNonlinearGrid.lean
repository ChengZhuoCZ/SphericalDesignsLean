import SphericalDesigns.LatitudeMassDFT
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real SphereCert.Support
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1500000
def pureImag (u:ZBox):Box:=⟨⟨0,0⟩,u⟩
lemma imag_ok {u:ZBox}{x:ℝ}(hx:u.Holds B x):Holds B (pureImag u) (I*(x:ℂ)):=by
  constructor
  · simp[pureImag,ZBox.Holds,Complex.mul_re]
  · simpa[pureImag,Complex.mul_im] using hx
def powB(b:Box):ℕ→Box
 | 0 => oneB
 | n+1 => mulB B (powB b n) b
lemma powB_ok {b:Box}{z:ℂ}(hb:Holds B b z)(n:ℕ):Holds B (powB b n) (z^n):=by
  induction n with
  | zero=>simpa[powB] using one_ok
  | succ n ih=>simpa only[powB,pow_succ] using hmul bpos ih hb
def nonlinearCell (n:ℕ)(u:ℚ):Box:= cmneg (powB (pureImag (rq u)) n)
theorem nonlinear_ok(n:ℕ)(u:ℚ):Holds B (nonlinearCell n u) (source n u):=cmneg_ok (powB_ok (imag_ok (rq_sound u)) n)
def linPart (s:Bool)(a t:ℚ)(p q:Box):Box:=
 let base:=addB (realScale (tcB s (a*t/2)) q) (cmneg (realScale (tcB s (a*(t-1)/2)) p))
 let d:=invPosB B (denCell a)
 if s then realScale d base else cmI (realScale (divPos d 2) base)
theorem lin_ok(s:Bool)(a t:ℚ){g:ℝ→ℂ}{p q:Box}
 (pH:Holds B p (g (a*t))) (qH:Holds B q (g (a*t-a)))
 (dh:0<(denCell a).lo)(ha:|((a/2:ℚ):ℝ)|≤4)
 (ht:|((a*t/2:ℚ):ℝ)|≤4)(hu:|((a*(t-1)/2:ℚ):ℝ)|≤4):
 Holds B (linPart s a t p q) (component s (Latitude.pairAt a t g)):=by
 have td:=tc_ok s _ ht;have ud:=tc_ok s _ hu;push_cast at td ud
 have base:=hadd (realScale_ok td qH) (cmneg_ok (realScale_ok ud pH))
 have den:(denCell a).Holds B (Real.sin ((a:ℝ)/2)):=by simpa using (rational_ok ha).1
 have d:=invPosB_sound bpos dh den
 have e:(1/2:ℝ)*(a*t-(a*t-a))=a/2:=by ring
 have f:(1/2:ℝ)*(a*t-a)=a*(t-1)/2:=by ring
 have k:(1/2:ℝ)*(a*t)=a*t/2:=by ring
 unfold linPart component Latitude.pairAt twoInverse;rw[e,f,k];cases s
 · simp only[Bool.false_eq_true,ite_false]
   convert cmI_ok (realScale_ok (divPos_sound (by decide:0<(2:ℤ)) d) base) using 1;simp only[tc,Bool.false_eq_true,ite_false,ite_true];push_cast;ring
 · simp only[ite_true]
   convert realScale_ok d base using 1;simp only[tc,Bool.false_eq_true,ite_false,ite_true];push_cast;ring
def termInput (s:Bool)(n:ℕ)(i:Fin 50)(j:ℕ):Box:=
 let a:=qratio i;let x:=centered j
 let p:=nonlinearCell n (a*x);let q:=nonlinearCell n (a*(x-1));let p':=nonlinearCell n (a*(x+1))
 addB (realScale (rq (qblend x)) (linPart s a x p q)) (realScale (rq (1-qblend x)) (linPart s a (x+1) p' p))
def termF(s:Bool)(n:ℕ)(i:Fin 50)(u:ℝ):ℂ:=component s (Latitude.pairAt (Operator.realRatio i) u (source n))
theorem termCont (s:Bool)(n:ℕ)(i:Fin 50):Continuous (termF s n i):=by
  change Continuous (fun x=>component s (Latitude.pairAt (Operator.realRatio i) x (source n)))
  rw[←funext (fun x=>base_ident s n (Operator.realRatio i) x)];exact cont_jet (at_chain s n _) 0
set_option maxHeartbeats 0 in
private theorem allDen:∀i:Fin 50,0<(denCell (qratio i)).lo:=by decide +kernel
theorem term_input (s:Bool)(n:ℕ)(i:Fin 50){j:ℕ}(hj:j<1024):Holds B (termInput s n i j)
 (Operator.period (termF s n i) (termCont s n i) ((j/1024:ℝ):AddCircle (1:ℝ))):=by
 rw[←center_point j,Operator.period_on _ (cent_rng hj)]
 let a:=qratio i;let x:=centered j
 have ap:0<(a:ℝ):=qratio_real i ▸ (Operator.true_parameters i).1
 have au:(a:ℝ)≤106/100:=qratio_real i ▸ (Operator.true_parameters i).2.1
 obtain ⟨lo,hi⟩:=cent_rng hj
 change -(1/2:ℝ)≤x at lo;change (x:ℝ)≤1/2 at hi
 have cap (y:ℚ)(hy:|(y:ℝ)|≤2):|((a*y/2:ℚ):ℝ)|≤4:=by
   push_cast;rw[abs_div,abs_mul,abs_of_pos ap,abs_of_pos (by norm_num:0<(2:ℝ))];linarith[mul_le_mul_of_nonneg_left hy ap.le]
 have h0:|((a/2:ℚ):ℝ)|≤4:=by push_cast;apply abs_le.mpr;constructor <;>linarith
 have xp:|(x:ℝ)|≤2:=by apply abs_le.mpr;constructor <;>linarith
 have xm:|((x-1:ℚ):ℝ)|≤2:=by push_cast;apply abs_le.mpr;constructor <;>linarith
 have xn:|((x+1:ℚ):ℝ)|≤2:=by push_cast;apply abs_le.mpr;constructor <;>linarith
 have z:=nonlinear_ok n (a*x);have m:=nonlinear_ok n (a*(x-1));have p:=nonlinear_ok n (a*(x+1));push_cast at z m p
 rw[show (a:ℝ)*(x-1)=a*x-a by ring] at m
 have mx:=lin_ok s a x z m (allDen i) h0 (cap _ xp) (cap _ xm)
 have pr:Holds B (nonlinearCell n (a*x)) (source n ((a:ℝ)*((x+1:ℚ):ℝ)-a)):=by simpa only[Rat.cast_add,Rat.cast_one,mul_add,mul_one,add_sub_cancel_right] using z
 have pr':Holds B (nonlinearCell n (a*(x+1))) (source n ((a:ℝ)*((x+1:ℚ):ℝ))):=by simpa using p
 have nx:=lin_ok s a (x+1) pr' pr (allDen i) h0 (cap _ xn) (by simpa using cap _ xp)
 have g:=rq_sound (qblend x);rw[qblend_eq] at g
 have v:=rq_sound (1-qblend x);push_cast at v;rw[qblend_eq] at v
 have b:=hadd (realScale_ok g mx) (realScale_ok v nx)
 change Holds B _ (Operator.blendF (termF s n i) (x:ℝ))
 simpa only[a,qratio_real,Rat.cast_add,Rat.cast_one,termInput,Operator.blendF,termF,x] using b
def termFFT(s:Bool)(n:ℕ)(i:Fin 50)(k:Fin 1024):Box:=normOut (run 10 (termInput s n i) k) 1024
theorem actual_term_fft (s:Bool)(n:ℕ)(i:Fin 50)(k:Fin 1024):Holds B (termFFT s n i k) (Operator.sample (termF s n i) (termCont s n i) 1024 (k:ℤ)):=
 samples_ok _ _ (fun _ h=>term_input s n i h) k
end
end SphericalDesigns.Construction.BoxFFT
