import SphericalDesigns.WindCells.ComplexEquation
namespace SphericalDesigns.Mask.Sample
open Real Coefficients
noncomputable section
set_option maxHeartbeats 900000
def zfilter (j:Bool)(m L:ℝ)(f:ℝ→ℂ)(t:ℝ):ℂ:=
 ((sqrt m*filtSel j (xScale m L t):ℝ):ℂ)*f t
def originalCG (j d:Bool)(m L:ℝ)(f:ℝ→ℂ)(t:ℝ):ℂ:=
 if d then (rate j:ℂ)*zfilter j m L f t else deriv (zfilter j m L f) t
theorem cG_is_original (j d:Bool){m L t:ℝ}{f:ℝ→ℂ}{v:ℂ}(h:HasDerivAt f v t)
 (lp:L≠0)(mp:m≠0)(wp:wScale L t≠0):
 cG j d m L f t=originalCG j d m L f t:=by
 let p:=fun y=>sqrt m*(filtSel j (xScale m L y))
 have jj:DifferentiableAt ℝ (filtSel j) (xScale m L t):=by cases j; exact (derivative_one _).differentiableAt; exact (derivative_two _).differentiableAt
 have dp:DifferentiableAt ℝ p t:= (jj.comp t (x_jet lp t wp mp).differentiableAt).const_mul _
 have eq:zfilter j m L f=(fun x=>p x • f x):=by funext; rfl
 have di:DifferentiableAt ℝ (zfilter j m L f) t:=by rw[eq];exact dp.smul h.differentiableAt
 have ec : (fun y=>(zfilter j m L f y).re)=filt (filtSel j) m L (fun y=>(f y).re):=by
  funext; simp [zfilter,filt,Complex.mul_re]
 have ei : (fun y=>(zfilter j m L f y).im)=filt (filtSel j) m L (fun y=>(f y).im):=by
  funext; simp [zfilter,filt,Complex.mul_im]
 have ⟨r,i⟩:=parts_der di.hasDerivAt
 cases d with
 |false=>
  apply Complex.ext
  · simpa only[cG,originalCG,trueG,ite_false,Bool.false_eq_true,ec] using r.deriv
  · simpa only[cG,originalCG,trueG,ite_false,Bool.false_eq_true,ei] using i.deriv
 |true=>apply Complex.ext <;>simp [cG,originalCG,trueG,Complex.mul_re,Complex.mul_im,←ec,←ei]
#print axioms cG_is_original
end
end SphericalDesigns.Mask.Sample
