import SphericalDesigns.WindMasks.Words
namespace SphericalDesigns.Mask
open scoped Real
noncomputable section
set_option maxHeartbeats 1000000
/-- Signed perturbation of a complex/real sample; 49/50 is coupled to
the negative coefficient 49, so no independent maximum is subtracted. -/
theorem reverse_Y {E:Type*}[SeminormedAddCommGroup E](a b:E):
 (49/50:ℝ)*‖a‖^2-49*‖b‖^2≤‖a-b‖^2:=by
 have h:‖a‖≤‖a-b‖+‖b‖:=by simpa using norm_add_le (a-b) b
 have h2:=sq_le_sq' (show -(‖a-b‖+‖b‖)≤‖a‖ by linarith[norm_nonneg a,norm_nonneg b,norm_nonneg (a-b)]) h
 nlinarith [sq_nonneg (‖a-b‖-49*‖b‖)]
/-- Pointwise two-window estimate for the true multipliers on any complex
meridian, after using w=m/x, before integration. -/
theorem compare_tangent {E:Type*}[SeminormedAddCommGroup E][NormedSpace ℝ E]
 (V H:E)(x r m f g q s d e b:ℝ)
 (hx:0≤x)(a0:0≤b)(hr:|r|≤1)(hm:310≤m)
 (loV:985/1000≤x*(f^2+g^2)+b)(loH:985/1000≤x*(q^2+s^2)+b)
 (hi:x^3*(d^2+e^2)/310^2≤4/10000):
 94/100*(‖V‖^2+‖H‖^2)≤
 x*(‖f•V-(r*x*d/m)•H‖^2+‖g•V-(r*x*e/m)•H‖^2+
    ‖q•H‖^2+‖s•H‖^2)+b*(‖V‖^2+‖H‖^2):=by
 have eq(a:ℝ)(v:E):‖a•v‖^2=a^2*‖v‖^2:=by rw[norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]
 have l1:=reverse_Y (f•V) ((r*x*d/m)•H)
 have l2:=reverse_Y (g•V) ((r*x*e/m)•H)
 simp only [eq] at l1 l2 ⊢
 have er: x*((r*x*d/m)^2+(r*x*e/m)^2)≤4/10000:=by
  have rp:r^2≤1:=by rcases abs_le.mp hr with ⟨h,k⟩;nlinarith[mul_nonneg (show 0≤1-r by linarith) (show 0≤1+r by linarith)]
  have mm:(310:ℝ)^2≤m^2:=by nlinarith[sq_nonneg (m-310)]
  have nn:0≤x^3*(d^2+e^2):=by positivity
  have den:0<m^2:=by positivity
  rw[show x*((r*x*d/m)^2+(r*x*e/m)^2)=r^2*(x^3*(d^2+e^2))/m^2 by ring,div_le_iff₀ den]
  have :=mul_le_mul_of_nonneg_right rp nn
  nlinarith
 have p:=mul_le_mul_of_nonneg_right loV (sq_nonneg ‖V‖)
 have q0:=mul_le_mul_of_nonneg_right loH (sq_nonneg ‖H‖)
 have e0:=mul_le_mul_of_nonneg_right er (sq_nonneg ‖H‖)
 have a1:=mul_le_mul_of_nonneg_left l1 hx
 have a2:=mul_le_mul_of_nonneg_left l2 hx
 nlinarith [mul_nonneg hx (mul_nonneg (add_nonneg (sq_nonneg q) (sq_nonneg s)) (sq_nonneg ‖H‖)),
   mul_nonneg a0 (sq_nonneg ‖V‖),sq_nonneg ‖V‖,sq_nonneg ‖H‖]
#print axioms compare_tangent
end
end SphericalDesigns.Mask
