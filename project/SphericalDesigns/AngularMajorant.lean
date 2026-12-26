import SphericalDesigns.TransitionGeometry
namespace SphericalDesigns.Construction.Transition.Geom
open Real Set
noncomputable section
private lemma pos_from_deriv{f g:ℝ→ℝ}(hd:∀x,HasDerivAt f (g x) x)
  (hp:∀x,0≤x→0≤g x)(z:f 0=0){x:ℝ}(h:0≤x):0≤f x:=by
 have mono:MonotoneOn f (Icc 0 x):=by
  apply monotoneOn_of_deriv_nonneg (convex_Icc ..)
  · exact fun t _=>(hd t).continuousAt.continuousWithinAt
  · exact fun t _=>(hd t).differentiableAt.differentiableWithinAt
  · intro t ht;rw[(hd t).deriv];exact hp t (interior_subset ht).1
 simpa only[z] using mono (left_mem_Icc.mpr h) (right_mem_Icc.mpr h) h
theorem cos_before_quartic{x:ℝ}(h:0≤x):cos x≤1-x^2/2+x^4/24:=by
 let f:ℝ→ℝ:=fun t=>1-t^2/2+t^4/24-cos t
 have hd(y:ℝ):HasDerivAt f (sin y-y+y^3/6) y:=by
  dsimp[f];convert ((((hasDerivAt_const y (1:ℝ)).sub (((hasDerivAt_id y).pow 2).div_const 2)).add
   (((hasDerivAt_id y).pow 4).div_const 24)).sub (hasDerivAt_cos y)) using 1 <;>norm_num <;>ring
 have a:=pos_from_deriv hd (fun y hy=>by linarith only[sin_after_cubic hy]) (by norm_num[f]) h
 exact sub_nonneg.mp a
theorem sin_before_quintic{x:ℝ}(h:0≤x):sin x≤x-x^3/6+x^5/120:=by
 let f:ℝ→ℝ:=fun t=>t-t^3/6+t^5/120-sin t
 have hd(y:ℝ):HasDerivAt f (1-y^2/2+y^4/24-cos y) y:=by
  dsimp[f];convert ((((hasDerivAt_id y).sub (((hasDerivAt_id y).pow 3).div_const 6)).add
   (((hasDerivAt_id y).pow 5).div_const 120)).sub (hasDerivAt_sin y)) using 1 <;>norm_num <;>ring
 have a:=pos_from_deriv hd (fun y hy=>sub_nonneg.mpr (cos_before_quartic hy)) (by norm_num[f]) h
 exact sub_nonneg.mp a
theorem scaled_upper{l h x R u q:ℝ}(Rp:0<R)(lo:0≤l)(lx:l/R≤x)(xh:x≤h/R)(up:0≤u)
 (cap:u*954≤100*q ∨ u*954*(120*h*R^4+h^5)≤100*q*120*R^5+u*954*20*l^3*R^2):
 (u/100)*954*sin x≤q:=by
 have xp:0≤x:=(div_nonneg lo Rp.le).trans lx
 rcases cap with a|a
 · nlinarith only[a,mul_nonneg up (sub_nonneg.mpr (sin_le_one x))]
 · have l3:=pow_le_pow_left₀ (div_nonneg lo Rp.le) lx 3
   have h5:=pow_le_pow_left₀ xp xh 5
   have f:sin x≤h/R-(l/R)^3/6+(h/R)^5/120:=by linarith only[sin_before_quintic xp,xh,l3,h5]
   calc (u/100)*954*sin x ≤ (u/100)*954*(h/R-(l/R)^3/6+(h/R)^5/120):=
             mul_le_mul_of_nonneg_left f (by positivity)
        _ ≤ q:=by
         rw[div_pow,div_pow]
         apply (le_of_mul_le_mul_right (a:=12000*R^5) _ (by positivity))
         field_simp [Rp.ne'] at *
         nlinarith only[a]
#print axioms scaled_upper
end
end SphericalDesigns.Construction.Transition.Geom
