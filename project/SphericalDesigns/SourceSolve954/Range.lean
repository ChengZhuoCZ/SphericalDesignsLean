import SphericalDesigns.SourceSolve954.SourceData
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Finset EndpointMatrix
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1700000
theorem from_int {b v:Array ℤ}{m:ℕ}(h:∀i:I250,|residual b v i.val|≤(m:ℤ)):
 ‖op Tm (sol v)-rhs b‖≤(m:ℝ)/(16*(sc:ℝ)*10^12):=by
 have ds:0<(16*(sc:ℝ)*10^12):=by norm_num[sc]
 apply (pi_norm_le_iff_of_nonneg (div_nonneg (Nat.cast_nonneg _) ds.le)).mpr
 intro i;change |op Tm (sol v) i-rhs b i|≤_
 rw[actual_defect,abs_div,abs_of_pos ds];apply div_le_div_of_nonneg_right _ ds.le
 exact_mod_cast h i
theorem from_peak {v:Array ℤ}{m:ℕ}(h:∀i:I250,|v[i.val]!|≤(m:ℤ)):
 ‖sol v‖≤(m:ℝ)/10^12:=by
 apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr;intro i
 change |(v[i.val]!:ℝ)/10^12|≤_
 rw[abs_div,abs_of_pos (by norm_num:0<(10:ℝ)^12)];apply div_le_div_of_nonneg_right _ (by positivity)
 exact_mod_cast h i
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
