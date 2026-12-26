import SphericalDesigns.Box954.RowBudgets
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.SourceSolve954.FullBaseline
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex Real Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 65536
theorem separate_core:
   1000*(wordmass true true+wordmass true false)≤1583*2^48:=by decide +kernel
lemma sector_core(c:Bool):
  42/100000000+coreMass c true+coreMass c false ≤ (rr (classIx c):ℝ):=by
 cases c
 · have n:=both_mass false
   norm_num [rr,classIx] at * <;>linarith only[n]
 · have z:(1000:ℝ)*((wordmass true true:ℝ)+wordmass true false) ≤1583*2^48:=by exact_mod_cast separate_core
   rw[coreMass_eq,coreMass_eq];norm_num only [rr,classIx];push_cast;norm_num <;>linarith only[z]
/-- Distinct tight row limits 1.584 and 6.342, for the infinite genuine
operator on an entirely unconstrained exterior input (not a symmetric one). -/
theorem actual_body_bound(c:Bool)(j:ℤ)(v:Node→ℝ):
 ‖body c j v‖ ≤ (rr (classIx c):ℝ)*‖v‖:=by
 have one (s:Bool):‖action c s (liftInput j v s)‖ ≤
    21/100000000*‖v‖+coreMass c s*‖v‖:=by
   have k:=action_source c s (x:=liftInput j v s) (y:=fun _=>0) (B:=‖v‖) (E:=‖v‖)
    (lift_bound j v s) (fun i _=>by simpa using lift_bound j v s i)
   simpa [finiteAct] using k
 unfold body
 apply (norm_add_le ..).trans
 have g:=mul_le_mul_of_nonneg_right (sector_core c) (norm_nonneg v)
 linarith only[one true,one false,g]
#print axioms actual_body_bound
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
