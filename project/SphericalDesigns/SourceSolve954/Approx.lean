import SphericalDesigns.SourceSolve954.Geometry
import SphericalDesigns.SourceSolve954.SourceData
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Full EndpointMatrix Finset Real
noncomputable section
set_option maxHeartbeats 700000
lemma thru {F:Type*}[SeminormedAddCommGroup F](a b c:F):‖a-c‖≤‖a-b‖+‖b-c‖:=by simpa only[dist_eq_norm] using dist_triangle a b c
theorem local_reference:‖reference 4-cropped 4‖≤500/2^48:=by
 unfold reference cropped;rw[←op_sub,lift_sub,sub_self]
 apply lift_norm
 · rw[op_sub,at954];exact finite_matrix_is_physical
 · rw[op_zero,norm_zero];norm_num
theorem full_reference:‖reference 4-trueOperator 4‖≤421/10^9:=by
 apply (thru _ (cropped 4) _).trans
 exact (add_le_add local_reference (crop_error 4)).trans (by norm_num)
theorem north_norm_bound (x:I250→ℝ):‖northExtend x‖≤‖x‖:=by
 apply (pi_norm_le_iff_of_nonneg (norm_nonneg x)).mpr;intro j;cases j with
 | inl i=>exact norm_le_pi_norm x i
 | inr t=>simpa[northExtend] using norm_nonneg x
theorem northern_reference (x:I250→ℝ):reference 4 (northExtend x)=northExtend (op Tm x):=by
 funext j;rw[reference,op_eval];cases j with
 | inl i=>simp[northExtend,Full.liftM,Fintype.sum_sum_type,op_eval,Matrix.fromBlocks]
 | inr t=> cases t <;>simp[northExtend,Full.liftM,Fintype.sum_sum_type,op_eval,Matrix.fromBlocks]
theorem delta_reference (b v:I250→ℝ):‖reference 4 (northExtend v)-northExtend b‖≤‖op Tm v-b‖:=by
 rw[northern_reference];have eq:northExtend (op Tm v)-northExtend b=northExtend (op Tm v-b):=by
  funext i;cases i <;>simp [northExtend]
 rw[eq];exact north_norm_bound _
theorem source_verified {b v:I250→ℝ}{y:Node→ℝ}{er bd ev:ℝ}
 (num:‖op Tm v-b‖≤er)(src:‖y-northExtend b‖≤bd)(normv:‖v‖≤ev):
 ∃u:Node→ℝ, trueOperator 4 u=y ∧ ‖u-northExtend v‖≤(295/100)*(er+bd+(421/10^9)*ev):=by
 obtain ⟨R,hr,hl,cap,_⟩:=true50 4
 let V:=northExtend v
 have hRV:R (trueOperator 4 V)=V:=by change (R*trueOperator 4) V=V;rw[hl];rfl
 have localer:‖reference 4 V-trueOperator 4 V‖≤(421/10^9)*ev:=by
  change ‖(reference 4-trueOperator 4) V‖≤_
  exact ((reference 4-trueOperator 4).le_opNorm V).trans (mul_le_mul full_reference ((north_norm_bound v).trans normv) (norm_nonneg _) (by norm_num))
 have close:‖y-trueOperator 4 V‖≤er+bd+(421/10^9)*ev:=by
  calc
   _ ≤ ‖y-northExtend b‖+‖northExtend b-reference 4 V‖+‖reference 4 V-trueOperator 4 V‖:=by
    exact (thru _ (reference 4 V) _).trans (add_le_add_right (thru _ (northExtend b) _) _)
   _ ≤ _:=by rw[norm_sub_rev (northExtend b) (reference 4 V)];linarith only[src,(delta_reference b v).trans num,localer]
 refine ⟨R y,?_,?_⟩
 · change (trueOperator 4*R) y=y;rw[hr];rfl
 · change ‖R y-V‖≤_;rw[←hRV,←ContinuousLinearMap.map_sub]
   exact (R.le_opNorm _).trans (mul_le_mul cap close (norm_nonneg _) (by norm_num))
#print axioms source_verified
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
