import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
open scoped BigOperators
namespace SphereCert.Support

/-- In either of the two residue half-sums the cost is independent of phases.
No complex orthogonality is assumed: this is a norm inequality after the terms have been grouped. -/
theorem residue_cost_inequality {E I:Type*} [SeminormedAddCommGroup E]
    (s:Finset I) (z:I→E) (x:E) (p:I→ℝ) (β:ℝ) (h0:0<β) (h1:β<1)
    (hp:∀i∈s,0<p i) (ht:∑i∈s,1/p i≤1) :
    β*‖x‖^2 - β/(1-β)*(∑i∈s,p i*‖z i‖^2) ≤ ‖x+∑i∈s,z i‖^2 := by
  let y:=∑i∈s,z i
  let A:=‖x+y‖
  let F:=‖y‖
  let P:=∑i∈s,p i*‖z i‖^2
  have hP:0≤P:=Finset.sum_nonneg (fun i hi=>mul_nonneg (hp i hi).le (sq_nonneg _))
  have hw:=(Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul s (f:=fun i=>1/p i)
    (g:=fun i=>p i*‖z i‖^2) (r:=fun i=>‖z i‖)
    (fun i hi=>div_nonneg (by norm_num) (hp i hi).le)
    (fun i hi=>mul_nonneg (hp i hi).le (sq_nonneg _))
    (fun i hi=>by field_simp [(hp i hi).ne']))
  have hy:F^2≤P := calc
    _ ≤ (∑i∈s, ‖z i‖)^2 := pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) _
    _ ≤ (∑i∈s,1/p i)*P := hw
    _ ≤ P := by simpa only [one_mul] using mul_le_mul_of_nonneg_right ht hP
  have htri:‖x‖≤A+F:=by
    simpa only [sub_self,add_sub_cancel_right,norm_neg] using (norm_sub_le (x+y) y)
  have xbd:=mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg x) htri 2) h0.le
  have bpos:0<1-β:=by linarith
  have hb:0≤β/(1-β):=div_nonneg h0.le bpos.le
  have sqid:A^2+(β/(1-β))*F^2-β*(A+F)^2=((1-β)*A-β*F)^2/(1-β):=by
    field_simp [bpos.ne'];ring
  have pos:0≤((1-β)*A-β*F)^2/(1-β):=div_nonneg (sq_nonneg _) bpos.le
  have zz:=mul_le_mul_of_nonneg_left hy hb
  change β*‖x‖^2 -β/(1-β)*P≤A^2
  linarith

noncomputable def residueTail (n:ℕ):ℝ:=∑i∈Finset.range n,1/((i:ℝ)+1)^2
theorem residueTail_succ (n:ℕ):residueTail (n+1)=residueTail n+1/((n:ℝ)+1)^2:=by
  simp only [residueTail,Finset.sum_range_succ]
theorem invsq_telescope (a:ℝ) (h:0<a) : 1/(a+1)^2 ≤ 1/a-1/(a+1) := by
  have hp:0<a+1:=by linarith
  field_simp [h,hp]
  nlinarith
/-- Rational and uniform in the truncation, without Bessel, inverse-square-series
or transcendental/float evaluations. After six terms use telescoping. -/
theorem residue_tail_bound (n:ℕ):residueTail n≤5/3 := by
  have step (k:ℕ):residueTail (6+k)+1/((6:ℝ)+k)≤residueTail 6+1/6:=by
    induction k with
    | zero => norm_num
    | succ k ih =>
      rw[show 6+k.succ=(6+k)+1 by omega,residueTail_succ]
      push_cast
      have v:=invsq_telescope ((6:ℝ)+k) (by positivity)
      convert (show residueTail (6+k)+1/((6:ℝ)+k+1)^2+1/(6+k+1)≤residueTail 6+1/6 from by linarith only [v,ih]) using 1 <;> ring_nf
  by_cases small:n<6
  · interval_cases n <;> norm_num [residueTail,Finset.sum_range_succ]
  · have h:=step (n-6)
    have e:6+(n-6)=n:=by omega
    rw[e] at h
    have hs:residueTail 6+1/6≤5/3:=by norm_num [residueTail,Finset.sum_range_succ]
    have pp:0≤1/((6:ℝ)+(n-6:ℕ)):=by positivity
    linarith

theorem appendix_B_cost_limits (n:ℕ) :
  (4/5:ℝ)+2*residueTail n/22<1 ∧ (4/5:ℝ)+(1+2*residueTail n)/22<1 := by
    have h:=residue_tail_bound n;constructor <;> linarith
theorem appendix_C_cost_limits (n:ℕ) :
  (4/5:ℝ)+2*residueTail n/120<1 ∧ (25/26:ℝ)+(1+2*residueTail n)/120<1 := by
    have h:=residue_tail_bound n;constructor <;> linarith
#print axioms residue_cost_inequality
#print axioms appendix_C_cost_limits
end SphereCert.Support
