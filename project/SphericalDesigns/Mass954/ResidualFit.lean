import SphericalDesigns.Mass954.Paired
import SphericalDesigns.Mass954.SolHankel
import SphericalDesigns.Mass954.SegmentBounds
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real ExactWordConvolution Kernel.Characteristic.Direct954 SourceSolve Full EndpointMatrix
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 65536
theorem any_digit(P i:ℕ):Fast.negDigit P i = signed SourceSolve.B104 P i:=by
 unfold Fast.negDigit signed unsigned SourceSolve.B104;rw[Nat.shiftRight_eq_div_pow,←pow_mul];rfl
lemma raw_source(s:Bool)(i:ℕ):Fast.bsrc s i=bword s i:=by
 unfold Fast.bsrc bword
 by_cases n:i<125 <;> cases s <;>simp only[n,decide_true,decide_false,Bool.and_true,Bool.and_false,Bool.false_and,Bool.true_and,if_true,if_false, Bool.false_eq_true,Bool.true_eq_false,southWord] <;>rfl
lemma score_true(s:Bool)(i:I250):
 |(if s then scoreS i else scoreN i)|≤2241016543869072 ∧
 |(if s then VS else VN)[i.val]!|≤1238963389111:=by
 have h:=all_stop s i
 simp only[Fast.stop] at h
 rw[any_digit,raw_source] at h
 cases s
 · simp only[Bool.false_eq_true,if_false] at h ⊢
   unfold scoreN;rw[word_at,Int.abs_eq_natAbs,Int.abs_eq_natAbs]; simp only[sel,decide_eq_true_eq] at *; exact_mod_cast h
 · simp only[if_true] at h ⊢
   unfold scoreS;rw[word_at,Int.abs_eq_natAbs,Int.abs_eq_natAbs]; simp only[sel,decide_eq_true_eq] at *; exact_mod_cast h
theorem true_end_residual:‖reference 4 proposal-exactrhs‖≤5/10^13:=by
 apply paired_residual _ (by norm_num)
 · apply le_trans (from_int (m:=2241016543869072) (fun i=>by rw[residualN];exact (score_true false i).1))
   norm_num[sc]
 · apply le_trans (from_int (m:=2241016543869072) (fun i=>by rw[residualS];exact (score_true true i).1))
   norm_num[sc]
theorem true_start_peak :‖proposal‖≤124/100:=by
 apply paired_norm (by norm_num)
 · exact (from_peak (m:=1238963389111) (fun i=>(score_true false i).2)).trans (by norm_num)
 · exact (from_peak (m:=1238963389111) (fun i=>(score_true true i).2)).trans (by norm_num)
 · intro j;have q:=all_coreB ⟨j.2.val,by have h:=j.2.isLt;have z:=g_id;omega⟩ j.1
   have e:|inWord j.1 (-(125+(j.2.val:ℤ))-1)|≤880:=by
    rw[Int.abs_eq_natAbs];exact_mod_cast q
   unfold midval;rw[abs_div,abs_of_pos (by norm_num:0<(10:ℝ)^12)]
   have ee:|((inWord j.1 (-(125+(j.2.val:ℤ))-1):ℤ):ℝ)|≤(880:ℝ):=by exact_mod_cast e
   exact (div_le_div_of_nonneg_right ee (by norm_num : (0:ℝ)≤10^12)).trans (by norm_num)
#print axioms true_end_residual
#print axioms true_start_peak
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
