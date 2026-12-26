import SphericalDesigns.PolarFFT954.Trace
import SphericalDesigns.LatitudeResidueRead
import SphericalDesigns.PolarProfileTail
namespace SphericalDesigns.Construction.PolarSinc
open Real Complex Finset Latitude Latitude.Kernel BoxFFT
noncomputable section
set_option maxHeartbeats 850000
def polarRequest(u:ℝ):ℂ:=smoothG 954 H954 α954 ((u/α954:ℝ):ℂ)
lemma genuine_pair_all(s:Bool)(x:ℝ):
 tPair s (x:ℂ)=component s (pairAt α954 x polarRequest):=by
 have n:α954≠0:=alpha954params.1.ne'
 have A:polarRequest (α954*x)=smoothG 954 H954 α954 (x:ℂ):=by
  rw[polarRequest,mul_div_cancel_left₀ _ n]
 have B:polarRequest (α954*x-α954)=smoothG 954 H954 α954 ((x:ℂ)-1):=by
  rw[polarRequest,show (α954*x-α954)/α954=x-1 by field_simp <;> ring] <;> push_cast <;> rfl
 unfold tPair pairG pairAt twoInverse;rw[A,B]
 rw[show 1/2*(α954*x-(α954*x-α954))=α954/2 by ring,
    show 1/2*(α954*x-α954)=α954*(x-1)/2 by ring,
    show 1/2*(α954*x)=α954*x/2 by ring]
 cases s <;>unfold merPart component <;>simp only[Bool.false_eq_true,ite_false,ite_true]
 all_goals push_cast <;>ring
lemma smooth_clip_action (s:Bool){x:ℝ}(xc:x∈Set.Icc (-(1/2):ℝ) (1/2)):
 Operator.blendF (Polar954FFT.f s) x=component s (kernelPair α954 x polarRequest):=by
 have eq(y:ℝ)(l: -(1/20)≤y)(u:y≤21/20):Polar954FFT.f s y=component s (pairAt α954 y polarRequest):=by
  unfold Polar954FFT.f clippedTrace;rw[clip_on l u,genuine_pair_all]
 rw[show component s (kernelPair α954 x polarRequest)=
   (Latitude.blend x:ℂ)*component s (pairAt α954 x polarRequest)+((1-Latitude.blend x:ℝ):ℂ)*component s (pairAt α954 (x+1) polarRequest)
   by cases s <;>rfl]
 unfold Operator.blendF
 by_cases a:x≤ -(1/20)
 · rw[blend_low a,eq (x+1) (by linarith[xc.1]) (by linarith)];simp
 by_cases b:1/20≤x
 · rw[blend_high b,eq x (by linarith) (by linarith[xc.2])];simp
 rw[eq x (by linarith) (by linarith),eq (x+1) (by linarith) (by linarith)]
/-- The actual clipped, analytic, periodized polar profile obeys the exact
two-frequency constraints even at the removable values. -/
theorem polar_mode {x:ℝ}(xc:x∈Set.Icc (-(1/2):ℝ) (1/2))(k:ℤ)(w:|α954*(x+k)|≤1):
 linFrequency (1/2) (α954*(x+k)) (Operator.blendF (Polar954FFT.f true) x)
 (Operator.blendF (Polar954FFT.f false) x)=polarRequest (α954*(x+k)):=by
 rw[smooth_clip_action _ xc,smooth_clip_action _ xc]
 exact every_alias (by norm_num[α954]:1<α954*(1-1/20))
  (by linarith only[alpha954params.2.2.2.2]:Real.sin (α954/2)≠0) xc polarRequest k w
#print axioms polar_mode
end
end SphericalDesigns.Construction.PolarSinc
