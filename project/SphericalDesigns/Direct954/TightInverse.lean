import SphericalDesigns.Direct954.Tighter
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Real EndpointMatrix
noncomputable section
theorem tight_all_continuous(a:ℝ)(ba:|a|≤106/100)(da:1/2<sin (a/2))
 (cl:|a-Operator.realRatio 4|≤21/10000):
 ∃R:(I250→ℝ)→L[ℝ](I250→ℝ),op (nearbyT a)*R=1 ∧ R*op (nearbyT a)=1 ∧ ‖R‖≤295/100:=by
 have z:=tight_lip a ba da;rw[norm_sub_rev] at z
 let A:=op (nearbyT a)
 have H:‖op Tm-A‖≤500/2^48+12*(21/10000):=calc
  _ ≤ ‖op Tm-op Ttrue‖+‖op Ttrue-A‖:=by simpa only[dist_eq_norm] using (dist_triangle (op Tm) (op Ttrue) A)
  _ ≤ _:=add_le_add finite_matrix_is_physical (z.trans (mul_le_mul_of_nonneg_left cl (by norm_num)))
 have e:1-op Qm*A=(1-op Qm*op Tm)+op Qm*(op Tm-A):=by rw[mul_sub];abel
 obtain ⟨b,RH⟩:=verified_integer_operator
 have d:=calc
  ‖1-op Qm*A‖ ≤ ‖1-op Qm*op Tm‖+‖op Qm*(op Tm-A)‖:=e ▸ norm_add_le ..
  _ ≤ 1/100+(271/100)*(500/2^48+12*(21/10000)):=add_le_add RH ((norm_mul_le ..).trans (mul_le_mul b H (norm_nonneg _) (by norm_num)))
 obtain ⟨R,p,q,h,_⟩:=exterior_inverse A (op Qm) b d (by norm_num)
 exact ⟨R,p,q,h.trans (by norm_num)⟩
theorem tight50(i:Fin 50):
 ∃R:(I250→ℝ)→L[ℝ](I250→ℝ),op (nearbyT (Operator.realRatio i))*R=1 ∧ R*op (nearbyT (Operator.realRatio i))=1 ∧ ‖R‖≤295/100:=by
 have aa:=Operator.true_parameters i
 apply tight_all_continuous _ (by simpa only[abs_of_pos aa.1] using aa.2.1) aa.2.2.1
 have e:∀i:Fin 50,|arg i-arg 4|≤21/10000:=by decide +kernel
 have h:((|arg i-arg 4|:ℚ):ℝ)≤((21/10000:ℚ):ℝ):=(Rat.cast_le (K:=ℝ)).mpr (e i)
 push_cast at h;simpa only[arg_real] using h
#print axioms tight50
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
