import SphericalDesigns.LatitudeFFTExecute
import SphericalDesigns.LatitudeExteriorGrid
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real SphereCert.Support
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 50000
def centered (j:ℕ):ℚ:=if j<512 then (j:ℚ)/1024 else (j:ℚ)/1024-1
def qratio(i:Fin 50):ℚ:=(Transition.Mass.frequency (Transition.Mass.period i):ℚ)/(Transition.Mass.period i:ℚ)
lemma qratio_real (i:Fin 50):((qratio i:ℚ):ℝ)=Operator.realRatio i:=by unfold qratio Operator.realRatio;push_cast;rfl
lemma cent_rng {j:ℕ}(hj:j<1024): -(1/2:ℝ)≤centered j ∧ ((centered j:ℚ):ℝ)≤1/2:=by
  unfold centered;split_ifs with h
  · have z:(j:ℝ)<512:=by exact_mod_cast h
    have z0:(0:ℝ)≤j:=by positivity
    push_cast;constructor <;>linarith
  · have l:(512:ℝ)≤j:=by exact_mod_cast le_of_not_gt h
    have u:(j:ℝ)<1024:=by exact_mod_cast hj
    push_cast;constructor <;>linarith
lemma center_point (j:ℕ): (((centered j:ℚ):ℝ):AddCircle (1:ℝ))=((j/1024:ℝ):AddCircle (1:ℝ)):=by
  unfold centered;split_ifs with h
  · push_cast;rfl
  · push_cast;rw[←AddCircle.coe_add_period 1 ((j:ℝ)/1024-1)];congr 1;ring
set_option maxHeartbeats 0 in
private theorem denominators:∀i:Fin 50,0<(denCell (qratio i)).lo:=by decide +kernel
lemma ext_cont (r c:Bool){a:ℝ}(dd:Real.sin (a/2)≠0):Continuous (exteriorActual r c a):=by
  rw[←funext (fun x=>exterior_ident r c a x dd)];exact cont_jet (exterior_chain r c a) 0
def inh (i:Fin 50):Real.sin (Operator.realRatio i/2)≠0:=
  (show 0<Real.sin (Operator.realRatio i/2) by linarith[(Operator.true_parameters i).2.2.1]).ne'
def extInput (r c:Bool)(i:Fin 50)(j:ℕ):Box:=extCell r c (qratio i) (centered j)
lemma ext_input (r c:Bool)(i:Fin 50){j:ℕ}(hj:j<1024):
    Holds B (extInput r c i j) (Operator.period (exteriorActual r c (Operator.realRatio i)) (ext_cont r c (inh i)) ((j/1024:ℝ):AddCircle (1:ℝ))):=by
  rw[←center_point j,Operator.period_on _ (cent_rng hj)]
  obtain ⟨ap,au,_⟩:=Operator.true_parameters i
  simpa only[extInput,qratio_real] using cell_ok r c (qratio i) (centered j) (qratio_real i ▸ ap) (qratio_real i ▸ au)
     (cent_rng hj).1 (cent_rng hj).2 (denominators i)
def exteriorFFT (r c:Bool)(i:Fin 50)(k:Fin 1024):Box:=normOut (run 10 (extInput r c i) k) 1024
/-- These enclosures are computed from degree and integer grid index. They use
no supplied Fourier values, no Arb premise, and no assumed root-of-unity accuracy. -/
theorem actual_exterior_fft (r c:Bool)(i:Fin 50)(k:Fin 1024):
 Holds B (exteriorFFT r c i k)
  (Operator.sample (exteriorActual r c (Operator.realRatio i)) (ext_cont r c (inh i)) 1024 (k:ℤ)):=
 samples_ok _ _ (fun _ h=>ext_input r c i h) k
end
end SphericalDesigns.Construction.BoxFFT
