import SphericalDesigns.WindTail.MaskTrace
namespace SphericalDesigns.Mask.Tail
open Real Coefficients
noncomputable section
set_option maxHeartbeats 1400000
lemma row_cauchy {E:Type*}[SeminormedAddCommGroup E][NormedSpace ℝ E](x y:ℝ)(u v:E):
 ‖x • u-y • v‖^2≤(x^2+y^2)*(‖u‖^2+‖v‖^2):=by
 have b:=norm_sub_le (x • u) (y • v)
 rw[norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs] at b
 have s:0≤ |x| *‖u‖+|y| *‖v‖:=by positivity
 have t:=(sq_le_sq₀ (norm_nonneg _) s).mpr b
 nlinarith only[t,sq_nonneg (|x| *‖v‖ - |y| *‖u‖),sq_abs x,sq_abs y,
  congrArg (fun a:ℝ=>a*‖u‖^2) (sq_abs x),congrArg (fun a:ℝ=>a*‖u‖^2) (sq_abs y),
  congrArg (fun a:ℝ=>a*‖v‖^2) (sq_abs x),congrArg (fun a:ℝ=>a*‖v‖^2) (sq_abs y)]
def filteredEnergy {E:Type*}[SeminormedAddCommGroup E][NormedSpace ℝ E]
 (m rho x:ℝ)(V H:E):ℝ:=|x| *(‖Mone x • V-(rho*x*Mone' x/m) • H‖^2+
 ‖Mtwo x • V-(rho*x*Mtwo' x/m) • H‖^2+‖(29/100*Qone x) • H‖^2+‖(118/100*Qtwo x) • H‖^2)
theorem by_trace {E:Type*}[SeminormedAddCommGroup E][NormedSpace ℝ E]
 {m rho x:ℝ}(mass:310≤m)(phase: |rho|≤1)(xx:x≠0)(V H:E):
 filteredEnergy m rho x V H≤traceAt x*(‖V‖^2+‖H‖^2):=by
 have xm:=abs_pos.mpr xx
 have mp:0<m:=by linarith
 have rr:rho^2≤1:=by simpa only[one_pow] using sq_le_sq' (abs_le.mp phase).1 (abs_le.mp phase).2
 have mm:(310:ℝ)^2≤m^2:=(sq_le_sq₀ (by norm_num) mp.le).mpr mass
 have rat:rho^2/m^2≤1/(310:ℝ)^2:=by
  apply (div_le_div_of_nonneg_right rr (sq_nonneg m)).trans
  exact one_div_le_one_div_of_le (by norm_num) mm
 have dc(d:ℝ):(rho*x*d/m)^2≤x^2*d^2/310^2:=by
  have I:=mul_le_mul_of_nonneg_right rat (mul_nonneg (sq_nonneg x) (sq_nonneg d))
  rw[div_pow,mul_pow,mul_pow];convert I using 1 <;> ring
 have b1:=row_cauchy (Mone x) (rho*x*Mone' x/m) V H
 have b2:=row_cauchy (Mtwo x) (rho*x*Mtwo' x/m) V H
 let T:=‖V‖^2+‖H‖^2
 have t0:0≤T:=by dsimp[T];positivity
 have f1:=mul_le_mul_of_nonneg_right (dc (Mone' x)) t0
 have f2:=mul_le_mul_of_nonneg_right (dc (Mtwo' x)) t0
 have q1(q:ℝ): ‖q • H‖^2≤q^2*T:=by
  rw[norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]
  exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (sq_nonneg ‖V‖)) (sq_nonneg q)
 have B:filteredEnergy m rho x V H≤ |x| *((Mone x)^2+(Mtwo x)^2+
  x^2*(Mone' x^2+Mtwo' x^2)/310^2+(29/100*Qone x)^2+(118/100*Qtwo x)^2)*T:=by
   unfold filteredEnergy;conv_rhs => rw[mul_assoc]
   apply mul_le_mul_of_nonneg_left _ xm.le
   dsimp[T] at f1 f2 ⊢
   have c1:=q1 (29/100*Qone x);have c2:=q1 (118/100*Qtwo x)
   dsimp[T] at c1 c2
   linarith only[b1,b2,f1,f2,c1,c2]
 apply B.trans
 apply le_of_eq
 rw[traceAt,(quotients x).1,(quotients x).2]
 dsimp only[T]
 by_cases hx:0≤x
 · simp only[abs_of_nonneg hx];field_simp[xx] <;>ring
 · simp only[abs_of_neg (lt_of_not_ge hx)];field_simp[xx] <;>ring
#print axioms by_trace
end
end SphericalDesigns.Mask.Tail
