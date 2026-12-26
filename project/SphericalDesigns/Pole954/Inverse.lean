import SphericalDesigns.Pole954.Physical
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
open Real Finset EndpointMatrix Matrix
noncomputable section
abbrev E954:=Ext→ℝ
def trueOperator : E954→L[ℝ]E954:=op (1-physicalA)
def finiteOperator : E954→L[ℝ]E954:=op (liftM Tm 1)
def preconditioner : E954→L[ℝ]E954:=op (liftM Qm 1)
def fourth :=EndpointSeries.P finiteOperator preconditioner 4
theorem two_pole_error:‖finiteOperator-trueOperator‖≤421/1000000000:=by
 have base:‖op (liftM (Tm-Ttrue) (0:M (Fin 510)))‖≤500/2^48:=by
  apply lift_norm
  · rw[op_sub];exact finite_matrix_is_physical
  · rw[op_zero,norm_zero];norm_num
 have step:finiteOperator-trueOperator=op (liftM (Tm-Ttrue) (0:M (Fin 510)))+op forgotten:=by
  unfold finiteOperator trueOperator;rw[true_periodic,op_sub]
  have e:=congrArg op (lift_sub Tm Ttrue (1:M (Fin 510)) 1)
  rw[op_sub,sub_self] at e
  rw[←e];abel
 rw[step];exact (norm_add_le ..).trans ((add_le_add base full_tail).trans (by norm_num))
/-- Inverse of the *whole* genuine periodized 2-component by 505-exterior-site matrix,
including both ends, the untouched central block, all Fourier aliases, and reversed south
first-moment sign. The polynomial Q⁽⁴⁾ is a certified finite inverse proxy. -/
theorem true_inverse:
 ∃ R:E954→L[ℝ]E954,trueOperator*R=1 ∧ R*trueOperator=1 ∧ ‖R‖≤274/100 ∧ ‖R-fourth‖≤33/10000000:=by
 have hq:‖preconditioner‖≤271/100:=restored_finite.1
 have h:‖1-preconditioner*finiteOperator‖≤1/100:=restored_finite.2
 have pow:‖(1-preconditioner*finiteOperator)^4‖≤(1/100:ℝ)^4:=by
  exact (norm_pow_le _ _).trans (pow_le_pow_left₀ (norm_nonneg _) h 4)
 have poly:‖fourth‖≤2738/1000:=by
  unfold fourth;rw[EndpointSeries.geoms]
  calc
   _ ≤ ∑j∈range 4,‖(1-preconditioner*finiteOperator)^j*preconditioner‖:=norm_sum_le ..
   _ ≤ ∑j∈range 4,(1/100:ℝ)^j*(271/100):=sum_le_sum fun j _=>EndpointSeries.pow_bound _ _ h hq j
   _ ≤ _:=by norm_num[sum_range_succ]
 obtain ⟨R,hr,hl,s,e⟩:=EndpointSeries.powered_inverse trueOperator finiteOperator preconditioner 4 pow poly two_pole_error (by norm_num)
 exact ⟨R,hr,hl,s.trans (by norm_num),e.trans (by norm_num)⟩
#print axioms true_inverse
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
