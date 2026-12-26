import SphericalDesigns.WindMasks.Binding
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
namespace SphericalDesigns.Mask.Coefficients
open Real
noncomputable section
set_option maxHeartbeats 900000
def wScale(L y:ℝ):ℝ:=L*sin (y/L)
def xScale(m L y:ℝ):ℝ:=m/wScale L y
theorem w_jet{L:ℝ}(l:L≠0)(y:ℝ):HasDerivAt (wScale L) (cos (y/L)) y:=by
 have h:=((hasDerivAt_sin _).comp y ((hasDerivAt_id y).div_const L)).const_mul L
 convert h using 1 <;>simp only[wScale,id_eq] <;>field_simp <;>ring
theorem x_jet{m L:ℝ}(l:L≠0)(y:ℝ)(w:wScale L y≠0)(mp:m≠0):
 HasDerivAt (xScale m L) (-(cos (y/L))*(xScale m L y)^2/m) y:=by
 have h:=(hasDerivAt_const y m).div (w_jet l y) w
 convert h using 1 <;>simp only[xScale] <;>field_simp <;>ring
theorem normalized_jet{m L y:ℝ}(l:L≠0)(w:wScale L y≠0)(mp:m≠0){M f:ℝ→ℝ}{d v:ℝ}
 (hM:HasDerivAt M d (xScale m L y))(hf:HasDerivAt f v y):
 HasDerivAt (fun z=>sqrt m*M (xScale m L z)*f z)
  (sqrt m*(M (xScale m L y)*v-(cos (y/L))*xScale m L y/m*d*(xScale m L y*f y))) y:=by
 have h:=((hM.comp y (x_jet l y w mp)).mul hf).const_mul (sqrt m)
 convert h using 1 <;>first | (funext i;dsimp;ring) | (simp only[Function.comp_apply];ring)
theorem quotient_jet (r m L y:ℝ)(f:ℝ→ℝ)(z mQ:ℝ)(eq:z=xScale m L y*mQ):
 r*(sqrt m*z*f y)=sqrt m*((r*mQ)*(xScale m L y*f y)):=by rw[eq];ring
#print axioms normalized_jet
end
end SphericalDesigns.Mask.Coefficients
