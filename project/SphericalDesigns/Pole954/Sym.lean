import SphericalDesigns.Direct954.ExteriorAll
import SphericalDesigns.Direct954.Nearby
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex
noncomputable section
theorem rc_even(x:ℝ):rc (-x)=rc x:=by simp only[rc,neg_mul,Real.cos_neg]
theorem H_flip(s:ℝ)(k:ℤ):H s (-k-1) = -H (-s) k:=by
 have e:ν (-k-1) (-π+s) = -(ν k (-π+-s)):=by unfold ν;push_cast;ring
 simp only[H,e,rc_even,div_neg]
def poleSign(c:Bool):ℝ:=if c then -1 else 1
theorem coefficient_flip(r c:Bool)(a:ℝ)(k:ℤ):
 coefficient r c a (-k-1)=poleSign r*poleSign c*coefficient r c a k:=by
 cases r <;> cases c <;> simp [coefficient,poleSign,H_flip] <;> ring <;> simp
theorem actual_flip(r c:Bool){a:ℝ}(h:0<a)(g:a<π)(k:ℤ):
 Operator.physCoeff (exteriorActual r c a) (-k-1) =
 ((poleSign r*poleSign c:ℝ):ℂ)*Operator.physCoeff (exteriorActual r c a) k:=by
 rw[physical_scalar r c h g,physical_scalar r c h g,coefficient_flip,Complex.ofReal_mul]
#print axioms actual_flip
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
