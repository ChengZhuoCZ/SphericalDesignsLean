import Mathlib.Analysis.Complex.Exponential
import Mathlib.Tactic
namespace SphericalDesigns.Polar
open Real
noncomputable section
lemma bounded_exp : exp (17/12:ℝ) < (18/25)*(12/5)^2:=by
 let z:ℝ:=17/(12*256)
 have zp:0<1-z:=by norm_num[z]
 have lo:1-z≤exp (-z):=by linarith only[Real.add_one_le_exp (-z)]
 have inv:exp z≤1/(1-z):=by
   rw[le_div_iff₀ zp]
   simpa only[←exp_add,add_neg_cancel,exp_zero] using mul_le_mul_of_nonneg_left lo (exp_pos z).le
 have p:=pow_le_pow_left₀ (exp_pos z).le inv 256
 rw[←exp_nat_mul] at p
 rw[show ((256:ℕ):ℝ)*z=17/12 by norm_num[z]] at p
 apply lt_of_le_of_lt p
 norm_num[z]
theorem rate720{u:ℝ}(h:7/5≤u):
 exp (((12/5:ℝ)-1/(12/5))/u)/(12/5)^2 ≤ 18/25:=by
 have pu:0<u:=by linarith
 rw[div_le_iff₀ (by norm_num)]
 apply le_trans _ bounded_exp.le
 apply exp_le_exp.mpr;apply (div_le_iff₀ pu).mpr
 linarith
/-- Independent rational cap on the entire high-order Euclidean source
with the actual population L²=910116; normalization includes both signs.
Does not assert the true row has passed the single-polygon cone bound. -/
theorem aggregate_tail_budget :
 (2:ℝ)*910116^2*(2/160)*(18/25)^160/(1-18/25)<(11/10000000:ℝ)^2:=by norm_num
#print axioms rate720
#print axioms aggregate_tail_budget
end
end SphericalDesigns.Polar
