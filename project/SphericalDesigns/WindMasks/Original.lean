import SphericalDesigns.WindMasks.Physical
import SphericalDesigns.WindMasks.PhysicalJets
import SphericalDesigns.WindMasks.Signals
namespace SphericalDesigns.Mask.Coefficients
open Real SphericalDesigns.Wind SphericalDesigns.Construction.MeridianFourier
open scoped Polynomial
noncomputable section
set_option maxHeartbeats 1300000
def filt(M:ℝ→ℝ)(m L:ℝ)(f:ℝ→ℝ)(y:ℝ):ℝ:=sqrt m * M (xScale m L y) * f y
/-- Manuscript (10) using actual derivatives and physical weight,
not unrelated independent coefficient polynomials. -/
theorem physical_equation_ten {m L y v:ℝ}{f:ℝ→ℝ}(hm:310≤m)(l:0<L)
 (wp:0<wScale L y)(hi:xScale m L y≤116/100)(hf:HasDerivAt f v y):
 94/100*wScale L y*(v^2+(xScale m L y*f y)^2)≤
 (deriv (filt Mone m L f) y)^2 + (29/100*filt Mone m L f y)^2+
 (deriv (filt Mtwo m L f) y)^2 + (118/100*filt Mtwo m L f y)^2+
 extra (xScale m L y)*wScale L y*(v^2+(xScale m L y*f y)^2):=by
 have mp:0<m:=by linarith
 let x:=xScale m L y;let h:=x*f y
 have xp:0≤x:=div_nonneg mp.le wp.le
 have xx:wScale L y*x=m:=by dsimp[x,xScale];field_simp
 have s1:=normalized_jet l.ne' wp.ne' mp.ne' (derivative_one x) hf
 have s2:=normalized_jet l.ne' wp.ne' mp.ne' (derivative_two x) hf
 have ineq:=equation_ten (E:=ℝ) v h x (cos (y/L)) m xp hi (abs_cos_le_one _) hm
 simp only[Real.norm_eq_abs,smul_eq_mul,sq_abs] at ineq
 have wt:=mul_le_mul_of_nonneg_left ineq wp.le
 have eq1:deriv (filt Mone m L f) y= _:=s1.deriv
 have eq2:deriv (filt Mtwo m L f) y= _:=s2.deriv
 rw[eq1,eq2];change _ ≤ _+(29/100*(sqrt m*Mone x*f y))^2+_+(118/100*(sqrt m*Mtwo x*f y))^2+_
 rw[(quotients x).1,(quotients x).2]
 dsimp only[h] at wt
 have regroup(e a b:ℝ):wScale L y*(x*e+a*b)=m*e+wScale L y*(a*b):=by rw[mul_add,←mul_assoc,xx]
 rw[regroup] at wt
 rw[(quotients x).1,(quotients x).2] at wt
 simp only[mul_pow,Real.sq_sqrt mp.le] at *
 convert wt using 1 <;> dsimp only[x] <;>ring
#print axioms physical_equation_ten
end
end SphericalDesigns.Mask.Coefficients
