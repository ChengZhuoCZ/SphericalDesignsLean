import SphericalDesigns.FiniteBrouwer
import SphericalDesigns.ThirdTaylor
import SphericalDesigns.WeightedRightInverse
open scoped BigOperators
namespace SphericalDesigns
noncomputable section
variable {E F:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
/-- Independent of individual coordinates: assemble the actual zonal and
oscillatory error norms in quadrature. The r term only affects the *zonal*
third derivative. This distinguishes the argument from the inaccurate
single-condition-number bound in a poorly conditioned zonal block. -/
theorem refined_node_estimate (a b c r v x y w:ℝ)
    (ha:0≤a)(hb:0≤b)(hc:0≤c)(hr:0≤r)(hv:|v|≤r)
    (hx:0≤x)(hy:0≤y)
    (xb:x≤a*v^2/2)(yb:y≤b*v^2/2+c*|v|^3/6) (wb:w^2≤x^2+y^2):
    w≤Real.sqrt (a^2+(b+c*r/3)^2)*v^2/2:=by
  have aa:0≤a*v^2/2:=by positivity
  have bb:0≤(b+c*r/3)*v^2/2:=by positivity
  have byb:y≤(b+c*r/3)*v^2/2:=by
    have p:=mul_le_mul_of_nonneg_left hv (mul_nonneg hc (sq_nonneg v))
    rw[pow_succ (|v|) 2,sq_abs] at yb
    nlinarith only [p,yb]
  have xB: x^2≤(a*v^2/2)^2:=(sq_le_sq₀ hx aa).mpr xb
  have yB: y^2≤((b+c*r/3)*v^2/2)^2:=(sq_le_sq₀ hy bb).mpr byb
  have q:=wb.trans (add_le_add xB yB)
  calc w≤|w|:=le_abs_self w
       _≤_:=by
         apply (sq_le_sq₀ (abs_nonneg _) (by positivity)).mp
         rw[sq_abs,div_pow,mul_pow,Real.sq_sqrt (by positivity)];nlinarith only[q]

/-- Finite-degree scalar certificate, Appendix C (1). A certificate supplies
the actual pointwise split estimates and the start correction. -/
theorem refined_finite_selfmap {ι:Type*} [Fintype ι]
    (R:F→L[ℝ]E) (start:F) (z:ι→F) (v x y:ι→ℝ) (e r a b c:ℝ)
    (ha:0≤a)(hb:0≤b)(hc:0≤c)(hr:0≤r)
    (energy:(∑i,(v i)^2)≤r^2) (hv:∀i,|v i|≤r)
    (hx:∀i,0≤x i)(hy:∀i,0≤y i)
    (xB:∀i,x i≤a*(v i)^2/2)(yB:∀i,y i≤b*(v i)^2/2+c*|v i|^3/6)
    (split:∀i,‖R (z i)‖^2≤(x i)^2+(y i)^2) (startB:‖R start‖≤e)
    (accepted:e+Real.sqrt (a^2+(b+c*r/3)^2)*r^2/2<r) :
    ‖R (start+∑i,z i)‖<r:=by
  let C:=Real.sqrt (a^2+(b+c*r/3)^2)
  have zB (i:ι):‖R (z i)‖≤(C/2)*(v i)^2:=by
    have h:=refined_node_estimate a b c r (v i) (x i) (y i) ‖R (z i)‖
      ha hb hc hr (hv i) (hx i) (hy i) (xB i) (yB i) (split i)
    dsimp[C];linarith only [h]
  rw[map_add,map_sum]
  calc _≤‖R start‖+‖∑i,R (z i)‖:=norm_add_le _ _
       _≤e+∑i,‖R (z i)‖:=add_le_add startB (norm_sum_le _ _)
       _≤e+∑i,C/2*(v i)^2:=add_le_add_left (Finset.sum_le_sum fun i _=>zB i) _
       _≤e+C/2*r^2:=by rw[←Finset.mul_sum];gcongr
       _<r:=by dsimp[C];linarith only[accepted]
end
end SphericalDesigns
