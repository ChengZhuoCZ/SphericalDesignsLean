import SphericalDesigns.ThirdCircle
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

def curveRowsDDD (F:Frame) (t:ℕ) (x v s:ℝ):FullRows t:=
  WithLp.toLp 2 fun i=> deriv (deriv (deriv (F.harmCurve (i.1.val+1) i.2))) (scaleL t v*s+x)*
    (scaleL t v)^3/scaleEig (i.1.val+1)

lemma curveRowsThirdD (F:Frame) (t:ℕ) (x v s:ℝ):
    HasDerivAt (curveRowsDD F t x v) (curveRowsDDD F t x v s) s:=by
  have de:HasDerivAt (fun k=>scaleL t v*k+x) (scaleL t v) s:=by
    simpa using (((hasDerivAt_id s).const_mul (scaleL t v)).add_const x)
  apply euclid_deriv
  intro i
  have hh:ContDiff ℝ 2 (deriv (F.harmCurve (i.1.val+1) i.2)):=(F.smooth_rval3 _ _).deriv'
  have h:ContDiff ℝ 1 (deriv (deriv (F.harmCurve (i.1.val+1) i.2))):=hh.deriv'
  convert ((((h.differentiable (by norm_num) _).hasDerivAt.comp s de).mul_const ((scaleL t v)^2)).div_const _) using 1
  ring

lemma degreeThird_scaled (F:Frame) (t:ℕ) (j:Fin t) (x v s:ℝ) :
    (∑ i:HarmIdx (j.val+1),(curveRowsDDD F t x v s ⟨j,i⟩)^2) ≤
       v^2*(∑ i:HarmIdx (j.val+1),(curveRowsDD F t x v s ⟨j,i⟩)^2) :=by
  let l:=j.val+1
  let a:=scaleL t v*s+x
  let q:=scaleL t v
  have ratio : |q*(l:ℝ)| ≤ |v| :=by
    dsimp[q,scaleL,l]
    rw[abs_mul,abs_div,abs_of_pos (show 0<(t:ℝ)+1 by positivity),abs_of_nonneg (by positivity : 0≤((j.val+1:ℕ):ℝ))]
    have e:((j.val+1:ℕ):ℝ)≤(t:ℝ)+1:=by
      have h:j.val+1≤t:=j.isLt
      exact (by exact_mod_cast h : ((j.val+1:ℕ):ℝ)≤t).trans (by linarith)
    apply (mul_le_mul_iff_left₀ (show 0<(t:ℝ)+1 by positivity)).mp
    calc (|v| / ((t:ℝ)+1) * ((j.val+1:ℕ):ℝ)) * ((t:ℝ)+1) =
           |v| * ((j.val+1:ℕ):ℝ) := by field_simp
         _ ≤ |v| * ((t:ℝ)+1):=mul_le_mul_of_nonneg_left e (abs_nonneg _)
  have qr:q^2*(l:ℝ)^2≤v^2:=by
    simpa only [sq_abs,mul_pow] using (sq_le_sq₀ (abs_nonneg _) (abs_nonneg _)).mpr ratio
  have b:=F.degreeThird_le j.val a
  have exact2:=F.degreeHessian j.val a
  change (∑ i:HarmIdx l,(deriv (deriv (F.harmCurve l i)) a)^2)=_ at exact2
  change (∑ i:HarmIdx l,(deriv (deriv (deriv (F.harmCurve l i))) a*q^3/scaleEig l)^2) ≤
    v^2*(∑ i:HarmIdx l,(deriv (deriv (F.harmCurve l i)) a*q^2/scaleEig l)^2)
  simp only [div_pow,mul_pow,←Finset.sum_div,←Finset.sum_mul]
  change _ ≤ (l:ℝ)^2*_ at b
  rw[←exact2] at b
  rw [←mul_div_assoc]
  apply (div_le_div_iff_of_pos_right (show 0<(scaleEig l)^2 by dsimp[scaleEig,l];positivity)).mpr
  calc
    _ ≤ ((l:ℝ)^2*(∑ i:HarmIdx l,(deriv (deriv (F.harmCurve l i)) a)^2))*(q^3)^2 :=
       mul_le_mul_of_nonneg_right b (sq_nonneg _)
    _ = (q^2*(l:ℝ)^2)*((∑ i:HarmIdx l,(deriv (deriv (F.harmCurve l i)) a)^2)*(q^2)^2):=by ring
    _ ≤ v^2*((∑ i:HarmIdx l,(deriv (deriv (F.harmCurve l i)) a)^2)*(q^2)^2):=
      mul_le_mul_of_nonneg_right qr (by positivity)

/-- Unconditional scaled third derivative bound for the entire true feature
vector at any configuration and in any unit tangent direction. -/
theorem true_third_norm (F:Frame) (t:ℕ) (x v s:ℝ) :
    ‖curveRowsDDD F t x v s‖≤Real.sqrt 3/4*|v|^3:=by
  have hh:‖curveRowsDDD F t x v s‖≤ |v| *‖curveRowsDD F t x v s‖:=by
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
    rw[mul_pow,sq_abs,EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
    simp only [Real.norm_eq_abs,sq_abs,Fintype.sum_sigma,Finset.mul_sum]
    exact Finset.sum_le_sum fun i _=>by simpa only[Finset.mul_sum] using degreeThird_scaled F t i x v s
  calc
    _ ≤ |v| *(Real.sqrt 3/4*v^2):=hh.trans (mul_le_mul_of_nonneg_left (true_Hessian_norm F t x v s) (abs_nonneg _))
    _=Real.sqrt 3/4*|v|^3:=by rw[pow_succ (|v|) 2,sq_abs];ring
end
end SphericalDesigns.Polar
