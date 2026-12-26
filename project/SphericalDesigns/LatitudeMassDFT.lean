import SphericalDesigns.LatitudeMassGrid
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real SphereCert.Support
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1500000
def spacCell (i:Fin 50):ZBox:=mulOut B piCell (rq ((2*(Transition.Mass.period i:ℚ))/(Transition.Mass.frequency (Transition.Mass.period i):ℚ)))
theorem spacing_ok(i:Fin 50):(spacCell i).Holds B (Transition.Geom.spacing i):=by
  have f:=rq_sound ((2*(Transition.Mass.period i:ℚ))/(Transition.Mass.frequency (Transition.Mass.period i):ℚ));push_cast at f
  convert mulOut_sound bpos pih f using 1;unfold Transition.Geom.spacing;ring
def massActual (s:Bool)(i:Fin 50)(x:ℝ):ℂ:=component s (Latitude.pairAt (Operator.realRatio i) x (massSource (Operator.realRatio i) (Transition.Geom.spacing i)))
theorem massCont (s:Bool)(i:Fin 50):Continuous (massActual s i):=by
  have u:=funext (fun x=>mass_ident s (Operator.true_parameters i).1 (Transition.Geom.spacing i) x)
  change Continuous (fun x=>component s _);rw[←u];exact cont_jet (mass_chain s _ _) 0
def massInput (s:Bool)(i:Fin 50)(j:ℕ):Box:=
 let x:=centered j; let a:=qratio i; let h:=spacCell i
 addB (realScale (rq (qblend x)) (massCellPart s a x h 0))
      (realScale (rq (1-qblend x)) (massCellPart s a x h 1))
set_option maxHeartbeats 0 in
private theorem positiveDen:∀i:Fin 50,0<(denCell (qratio i)).lo:=by decide +kernel
theorem mass_input (s:Bool)(i:Fin 50){j:ℕ}(hj:j<1024):Holds B (massInput s i j)
 (Operator.period (massActual s i) (massCont s i) ((j/1024:ℝ):AddCircle (1:ℝ))):=by
 rw[←center_point j,Operator.period_on _ (cent_rng hj)]
 let x:=centered j;let a:=qratio i;let h:=Transition.Geom.spacing i
 have pr:=Operator.true_parameters i
 have ap:0<(a:ℝ):=qratio_real i ▸ pr.1
 have au:(a:ℝ)≤106/100:=qratio_real i ▸ pr.2.1
 obtain ⟨lo,hi⟩:=cent_rng hj
 change -(1/2:ℝ)≤x at lo;change (x:ℝ)≤1/2 at hi
 have cap:|π*(2*(x:ℝ))|≤4:=by
  rw[abs_mul,abs_of_pos pi_pos];have xr:|2*(x:ℝ)|≤1:=by apply abs_le.mpr;constructor <;> linarith
  exact (mul_le_mul_of_nonneg_left xr pi_pos.le).trans (by linarith[pi_lt_four])
 have aa:|((a/2:ℚ):ℝ)|≤4:=by push_cast;apply abs_le.mpr;constructor <;> linarith
 have pt (k:ℤ)(kl: -1≤k)(ku:k≤1):|((a*(x+k)/2:ℚ):ℝ)|≤4:=by
  have l:(-1:ℝ)≤k:=by exact_mod_cast kl
  have u:(k:ℝ)≤1:=by exact_mod_cast ku
  have w:|(x:ℝ)+k|≤2:=by apply abs_le.mpr;constructor <;>linarith
  push_cast;rw[abs_div,abs_mul,abs_of_pos ap,abs_of_pos (by norm_num:0<(2:ℝ))]
  have z:=mul_le_mul_of_nonneg_left w ap.le;linarith
 have t0:=massCellPart_ok s a x (spacing_ok i) 0 cap aa (positiveDen i) (pt _ (by decide) (by decide)) (pt _ (by decide) (by decide))
 have t1:=massCellPart_ok s a x (spacing_ok i) 1 cap aa (positiveDen i) (pt _ (by decide) (by decide)) (pt _ (by decide) (by decide))
 have g:=rq_sound (qblend x);rw[qblend_eq] at g
 have v:=rq_sound (1-qblend x);push_cast at v;rw[qblend_eq] at v
 have both:=hadd (realScale_ok g t0) (realScale_ok v t1)
 simp only[Int.cast_zero,add_zero,Int.cast_one] at both
 change Holds B _ (Operator.blendF (massActual s i) (x:ℝ));unfold Operator.blendF massActual
 rw[←massBody_ident s pr.1,←massBody_ident s pr.1]
 simpa only[a,qratio_real] using both
def massFFT(s:Bool)(i:Fin 50)(k:Fin 1024):Box:=normOut (run 10 (massInput s i) k) 1024
theorem actual_mass_fft (s:Bool)(i:Fin 50)(k:Fin 1024):Holds B (massFFT s i k)
 (Operator.sample (massActual s i) (massCont s i) 1024 (k:ℤ)):=samples_ok _ _ (fun _ h=>mass_input s i h) k
end
end SphericalDesigns.Construction.BoxFFT
