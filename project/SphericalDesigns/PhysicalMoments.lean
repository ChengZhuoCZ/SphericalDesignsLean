import SphericalDesigns.ActualWindowTail
namespace SphericalDesigns.Construction.Window
noncomputable section
open Real MeasureTheory Set
lemma moments_one_side (j:ℕ)(hj:j≤1){T:ℝ}(hv:2*π<speed*T):
    IntegrableOn (fun y:ℝ=>y^j*(K y)^2) (Ioi T) ∧
    2*(∫y in Ioi T,y^j*(K y)^2)≤upperTail π j T:=by
  have t:0<T:=by unfold speed at hv;linarith[pi_pos]
  have d:=den_positive pi_pos hv
  have mm:0≤M T:=by unfold M;positivity
  have fcont:Continuous (fun y:ℝ=>y^j*(K y)^2):=(continuous_id.pow _).mul (K_continuous.pow _)
  have aux (n:ℕ)(hn:1<n)
      (bound:∀y∈Ioi T,y^j*(K y)^2≤M T*(1/y^n)):
      IntegrableOn (fun y:ℝ=>y^j*(K y)^2) (Ioi T) ∧
      (∫y in Ioi T,y^j*(K y)^2)≤M T/(T^(n-1)*((n-1:ℕ):ℝ)):=by
    obtain ⟨ig,e⟩:=inv_power n hn t
    have i:IntegrableOn (fun y:ℝ=>M T*(1/y^n)) (Ioi T):=ig.const_mul _
    have f:IntegrableOn (fun y:ℝ=>y^j*(K y)^2) (Ioi T):=by
      apply i.mono' fcont.aestronglyMeasurable
      filter_upwards[ae_restrict_mem measurableSet_Ioi] with y hy
      have yy:0≤y:=(t.trans hy).le
      change ‖y^j*(K y)^2‖≤_
      rw[Real.norm_of_nonneg (by positivity)]
      exact bound y hy
    refine ⟨f,?_⟩
    calc _≤∫y in Ioi T, M T*(1/y^n):=setIntegral_mono_on f i measurableSet_Ioi bound
         _=_:=by rw[integral_const_mul,e];ring
  interval_cases j
  · have h:=aux 10 (by decide) (fun y hy=>by simpa using (pointwise_moments hv hy.le).1)
    refine ⟨h.1,(mul_le_mul_of_nonneg_left h.2 zero_le_two).trans_eq ?_⟩
    unfold upperTail M speed;norm_num;field_simp <;> ring
  · have h:=aux 9 (by decide) (fun y hy=>by simpa using (pointwise_moments hv hy.le).2)
    refine ⟨h.1,(mul_le_mul_of_nonneg_left h.2 zero_le_two).trans_eq ?_⟩
    unfold upperTail M speed;norm_num;field_simp <;> ring
/-- Combine the equal positive and negative tail moments. -/
theorem both_physical_moments (j:ℕ)(hj:j≤1){T:ℝ}(hv:2*π<speed*T):
    (∫y in Ioi T,|y|^j*(K y)^2)+(∫y in Iio (-T),|y|^j*(K y)^2)≤upperTail π j T:=by
  let f:=fun y:ℝ=>|y|^j*(K y)^2
  have t:0<T:=by unfold speed at hv;linarith[pi_pos]
  have ev (y:ℝ):f (-y)=f y:=by simp[f,K_even]
  have posi:(∫y in Ioi T,f y)=∫y in Ioi T,y^j*(K y)^2:=by
    apply setIntegral_congr_fun measurableSet_Ioi;intro y hy; dsimp[f];rw[abs_of_pos (t.trans hy)]
  have negi:(∫y in Iio (-T),f y)=(∫y in Ioi T,f y):=by
    rw[←integral_Iic_eq_integral_Iio]
    have w:=integral_comp_neg_Iic (-T) f
    simp only [neg_neg,ev] at w
    exact w
  change (∫y in Ioi T,f y)+(∫y in Iio (-T),f y)≤_
  rw[negi,posi,←two_mul];exact (moments_one_side j hj hv).2
end
end SphericalDesigns.Construction.Window
