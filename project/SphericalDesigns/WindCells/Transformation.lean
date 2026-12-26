import SphericalDesigns.WindCells.PairsPhysical
import SphericalDesigns.WindCells.Sites
namespace SphericalDesigns.Mask.Sample
open Real Coefficients
noncomputable section
def filtSel(j:Bool):ℝ→ℝ:=if j then Mtwo else Mone
def rate(j:Bool):ℝ:=(rN j:ℝ)/100
def trueG (j ch:Bool)(m L:ℝ)(f:ℝ→ℝ)(s:ℝ):ℝ:=
 if ch then rate j*filt (filtSel j) m L f s else deriv (filt (filtSel j) m L f) s
/-- Actual derivatives and values U'_j,r_j U_j at the shifted site. -/
theorem physical_G {m L y w x v:ℝ}{f:ℝ→ℝ}(lm:L≠0)(mp:0<m)(wc:0<w)
 (xw:x=m/w)(ww:0<wScale L y)(df:HasDerivAt f v y)(j ch:Bool):
 trueG j ch m L f y=
 sqrt m*component (fields (xScale m L y)) x (w/wScale L y) (-(cos (y/L))*310/m)
    j ch v (xScale m L y*f y):=by
 have p1: HasDerivAt Mone (Mone' (xScale m L y)) (xScale m L y):=derivative_one _
 have p2: HasDerivAt Mtwo (Mtwo' (xScale m L y)) (xScale m L y):=derivative_two _
 have scale:(w/wScale L y)*x=xScale m L y:=by rw[xw,xScale];field_simp
 have d1:deriv (filt Mone m L f) y= _ := (normalized_jet lm ww.ne' mp.ne' p1 df).deriv
 have d2:deriv (filt Mtwo m L f) y= _ := (normalized_jet lm ww.ne' mp.ne' p2 df).deriv
 cases j <;>cases ch
 · change deriv (filt Mone m L f) y= sqrt m*(Mone _*v + _*(xScale m L y*f y))
   rw[d1]
   change _=sqrt m*(Mone _*v+((-(cos (y/L))*310/m)*((w/wScale L y)*(x/310)*Mone' _))*(xScale m L y*f y))
   rw[show (w/wScale L y)*(x/310)=xScale m L y/310 by rw[←mul_div_assoc,scale]];ring
 · change rate false*(sqrt m*Mone _*f y)=sqrt m*(0*v+(Qone _*rate false)*(xScale m L y*f y))
   rw[(quotients _).1];ring
 · change deriv (filt Mtwo m L f) y=sqrt m*(Mtwo _*v+ _*(xScale m L y*f y))
   rw[d2]
   change _=sqrt m*(Mtwo _*v+((-(cos (y/L))*310/m)*((w/wScale L y)*(x/310)*Mtwo' _))*(xScale m L y*f y))
   rw[show (w/wScale L y)*(x/310)=xScale m L y/310 by rw[←mul_div_assoc,scale]];ring
 · change rate true*(sqrt m*Mtwo _*f y)=sqrt m*(0*v+(Qtwo _*rate true)*(xScale m L y*f y))
   rw[(quotients _).2];ring
#print axioms physical_G
end
end SphericalDesigns.Mask.Sample
