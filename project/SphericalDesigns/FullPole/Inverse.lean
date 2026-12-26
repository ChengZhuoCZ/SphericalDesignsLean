import SphericalDesigns.FullPole.Physical
import SphericalDesigns.Direct954.TightInverse
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
open Real Finset EndpointMatrix Matrix
noncomputable section
set_option maxHeartbeats 1100000
abbrev E(z:Fin 50):=Ext (middle z)→ℝ
def trueOperator(z:Fin 50):E z→L[ℝ]E z:=op (1-physicalA z)
def cropped(z:Fin 50):E z→L[ℝ]E z:=op (liftM (nearbyT (Operator.realRatio z)) 1)
def reference(z:Fin 50):E z→L[ℝ]E z:=op (liftM Tm 1)
def precond(z:Fin 50):E z→L[ℝ]E z:=op (liftM Qm 1)
def sixth(z:Fin 50):=EndpointSeries.P (cropped z) (precond z) 6
lemma crop_error(z:Fin 50):‖cropped z-trueOperator z‖≤42/100000000:=by
 unfold trueOperator cropped;rw[true_periodic,op_sub,sub_sub_cancel];exact full_tail z
lemma parameter_close(z:Fin 50):|Operator.realRatio z-Operator.realRatio 4|≤21/10000:=by
 have e:∀i:Fin 50,|arg i-arg 4|≤21/10000:=by decide +kernel
 have h:((|arg z-arg 4|:ℚ):ℝ)≤((21/10000:ℚ):ℝ):=(Rat.cast_le (K:=ℝ)).mpr (e z)
 push_cast at h;simpa only[arg_real] using h
lemma ref_error(z:Fin 50):‖reference z-cropped z‖≤500/2^48+12*(21/10000):=by
 have h:=Operator.true_parameters z
 have lip:=tight_lip _ (by simpa only[abs_of_pos h.1] using h.2.1) h.2.2.1
 rw[norm_sub_rev] at lip
 unfold reference cropped;rw[←op_sub,lift_sub,sub_self]
 apply lift_norm
 · rw[op_sub]
   calc
    _ ≤ ‖op Tm-op Ttrue‖+‖op Ttrue-op (nearbyT (Operator.realRatio z))‖:=by
       simpa only[dist_eq_norm] using dist_triangle (op Tm) (op Ttrue) (op (nearbyT (Operator.realRatio z)))
    _ ≤ _:=add_le_add finite_matrix_is_physical (lip.trans (mul_le_mul_of_nonneg_left (parameter_close z) (by norm_num)))
 · rw[op_zero,norm_zero];norm_num
lemma first_residual(z:Fin 50): ‖1-precond z*cropped z‖≤79/1000:=by
 obtain ⟨b,r⟩:=restored_finite (g:=middle z)
 have H:1-precond z*cropped z=(1-precond z*reference z)+precond z*(reference z-cropped z):=by rw[mul_sub];abel
 rw[H];apply (norm_add_le ..).trans
 apply (add_le_add r ((norm_mul_le ..).trans (mul_le_mul b (ref_error z) (norm_nonneg _) (by norm_num)))).trans
 norm_num
/-- For each of the 50 periods L=950,…,999, the periodized physical operator with
both poles and all omitted Fourier aliases has a two-sided inverse below 2.95.
Its explicit six-term crop-based polynomial is within 5e-6 of that inverse. -/
theorem true50(z:Fin 50):
 ∃R:E z→L[ℝ]E z,trueOperator z*R=1 ∧ R*trueOperator z=1 ∧ ‖R‖≤295/100 ∧ ‖R-sixth z‖≤5/1000000:=by
 have h:=first_residual z
 have hq:‖precond z‖≤271/100:=(restored_finite (g:=middle z)).1
 have pow:‖(1-precond z*cropped z)^6‖≤(79/1000:ℝ)^6:=
  (norm_pow_le _ _).trans (pow_le_pow_left₀ (norm_nonneg _) h 6)
 have poly:‖sixth z‖≤2943/1000:=by
  unfold sixth;rw[EndpointSeries.geoms]
  calc
   _ ≤ ∑j∈range 6,‖(1-precond z*cropped z)^j*precond z‖:=norm_sum_le ..
   _ ≤ ∑j∈range 6,(79/1000:ℝ)^j*(271/100):=sum_le_sum fun j _=>EndpointSeries.pow_bound _ _ h hq j
   _ ≤ _:=by norm_num[sum_range_succ]
 obtain ⟨R,hr,hl,hrn,hre⟩:=EndpointSeries.powered_inverse (trueOperator z) (cropped z) (precond z) 6 pow poly (crop_error z) (by norm_num)
 exact ⟨R,hr,hl,hrn.trans (by norm_num),hre.trans (by norm_num)⟩
#print axioms true50
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
