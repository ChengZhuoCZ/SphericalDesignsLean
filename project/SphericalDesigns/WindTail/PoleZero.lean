import SphericalDesigns.WindTail.ScalarJets
import SphericalDesigns.WindTail.NegativeTrace
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1150000
theorem filtered_pole_zero {m k L:ℕ}(mass:310≤m)(j:Bool)(w:Fin (k+1)→ℂ)
 (y:ℝ)(pole:sin (y/L)=0):
 zfilter j m L (nativePsi m k L w) y=0 ∧
   deriv (zfilter j m L (nativePsi m k L w)) y=0:=by
 let p:=coeffWord j
 have dl:2+p.length≤m+1:=by have H:=coeffWord_length j;dsimp[p];omega
 obtain ⟨R,Rs,Re⟩:=lower_order p ((m:ℝ)/L) 2 m (by decide) dl
 let q:=channelPoly m k (fun i=>(w i).re)
 let u:=channelPoly m k (fun i=>(w i).im)
 let U:=fun z:ℝ=>(sqrt m/(den:ℝ)*R (sin (z/L)):ℝ)
 let H:=fun z:ℝ=>(U z:ℂ)*((q.eval (cos (z/L)):ℝ)+(u.eval (cos (z/L)):ℝ)*Complex.I)
 have fact:zfilter j m L (nativePsi m k L w)=(fun z:ℝ=>(sin (z/L)^2:ℝ) • H z):=by
   funext z
   have eq:(m:ℝ)/(L:ℝ)/Real.sin (z/L)=(m:ℝ)/((L:ℝ)*Real.sin (z/L)):=by ring
   have v:=Re (sin (z/L));rw[eq] at v
   apply Complex.ext <;>simp only[zfilter,nativePsi,coeffWord_eval,xScale,wScale,H,U,Complex.real_smul,
    Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,
    Complex.ofReal_im,mul_zero,zero_mul,zero_add,add_zero,sub_zero,zero_sub,mul_one,channel_poly]
   · dsimp[p,q] at *;linear_combination (sqrt m*(channelPoly m k (fun i=>(w i).re)).eval (cos (z/L))/(den:ℝ))*v
   · dsimp[p,u] at *;linear_combination (sqrt m*(channelPoly m k (fun i=>(w i).im)).eval (cos (z/L))/(den:ℝ))*v
 have R0:Differentiable ℝ R:=Rs.differentiable (by simp)
 have U0:Differentiable ℝ U:=by dsimp[U];fun_prop
 have H0:DifferentiableAt ℝ H y:=by
   have Hp (q:Polynomial ℝ):Differentiable ℝ (fun z:ℝ=>q.eval (cos (z/L))):=((poly_smooth q).differentiable (by simp)).comp (by fun_prop)
   dsimp[H];exact (U0 y).hasDerivAt.ofReal_comp.differentiableAt.mul (((Hp q y).hasDerivAt.ofReal_comp.differentiableAt).add (((Hp u y).hasDerivAt.ofReal_comp.differentiableAt).mul_const _))
 have S:HasDerivAt (fun z:ℝ=>sin (z/L)^2) 0 y:=by
   have F:=((Real.hasDerivAt_sin (y/L)).comp y ((hasDerivAt_id y).div_const (L:ℝ))).pow 2
   simpa [pole,Function.comp_def] using F
 rw[fact]
 constructor
 · simp[pole]
 · change deriv ((fun z:ℝ=>sin (z/L)^2) • H) y=0
   simpa only[pole,zero_pow (by decide : 2≠0),zero_smul,add_zero] using (S.smul H0.hasDerivAt).deriv
theorem four_zero {m k L:ℕ}(mass:310≤m)(w:Fin (k+1)→ℂ)(y:ℝ)(pole:sin (y/L)=0):
 physicalFour m L (nativePsi m k L w) y=0:=by
 have A:=filtered_pole_zero mass false w y pole
 have B:=filtered_pole_zero mass true w y pole
 simp[physicalFour,originalCG,A.1,A.2,B.1,B.2]
#print axioms four_zero
end
end SphericalDesigns.Mask.Tail
