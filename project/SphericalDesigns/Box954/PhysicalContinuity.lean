import SphericalDesigns.LatitudeConvolutionRemainder
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex Set Kernel
noncomputable section
set_option maxHeartbeats 750000
/-- No division by a possibly zero tangent magnitude in the map used for
Brouwer.  The displacement vector is given by south/east components and
the coefficient of its vertical component uses sinc, including at zero. -/
def latitudeAfter(L θ u v:ℝ):ℝ:=let r:=sqrt (u^2+v^2)/L
 Real.arccos (Real.cos θ*Real.cos r-(u/L)*Real.sin θ*Real.sinc r)
theorem continuous_latitudeAfter {T:Type*}[TopologicalSpace T](L:ℝ){θ u v:T→ℝ}
 (hc:Continuous θ)(hu:Continuous u)(hv:Continuous v):
 Continuous (fun x=>latitudeAfter L (θ x) (u x) (v x)):=by
 let r:T→ℝ:=fun x=>sqrt (u x^2+v x^2)/L
 have h:Continuous r :=(Real.continuous_sqrt.comp ((hu.pow 2).add (hv.pow 2))).div_const L
 exact Real.continuous_arccos.comp (((Real.continuous_cos.comp hc).mul (Real.continuous_cos.comp h)).sub
   (((hu.div_const L).mul (Real.continuous_sin.comp hc)).mul (Real.continuous_sinc.comp h)))
theorem physical_kernel_cont {T:Type*}[TopologicalSpace T](s:Bool)(n:ℕ){a B:ℝ}
 (a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))(g:ℤ→T→ℂ)
 (hc:∀l,Continuous (g l))(hu:∀l x,‖g l x‖≤B):
 Continuous (fun x=>convolution s n a (fun l=>g l x)):=by
 have A:=physical_l1 s n a0 a1 dd
 apply continuous_tsum (fun l=>(continuous_const.mul (hc l))) (A.1.mul_right B)
 intro l x;rw[norm_mul];exact mul_le_mul_of_nonneg_left (hu l x) (norm_nonneg _)
theorem physical_tail_cont {T:Type*}[TopologicalSpace T](s:Bool){a:ℝ}
 (a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))(g:ℕ→ℤ→T→ℂ)
 (hc:∀n l,Continuous (g n l))(hu:∀n,16≤n→∀l x,‖g n l x‖≤(Beta.Bhat n:ℝ)/n.factorial):
 Continuous (fun x=>totalConvolution s a (fun n l=>g n l x)):=by
 apply continuous_tsum (fun j=>physical_kernel_cont s (15+j) a0 a1 dd (g (16+j))
   (hc _) (hu _ (by omega))) Beta.real_tail.1
 intro j x
 have e:=(convolution_bound s (15+j) a0 a1 dd (fun l=>g (16+j) l x) (fun l=>hu (16+j) (by omega) l x)).2
 apply e.trans_eq; rw[show 15+j+1=16+j by omega];unfold Beta.powerTail;push_cast;ring
#print axioms continuous_latitudeAfter
#print axioms physical_tail_cont
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
