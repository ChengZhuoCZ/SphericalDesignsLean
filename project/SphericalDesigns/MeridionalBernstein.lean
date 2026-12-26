import SphericalDesigns.MeridionalParseval
import SphericalDesigns.TransitionEnergy
namespace SphericalDesigns.Construction.MeridianFourier
open Real Set MeasureTheory Finset
open Transition
noncomputable section
set_option maxHeartbeats 800000
@[fun_prop] theorem smooth_profile (b:Bool)(L n:ℕ)(A:ℕ→ℝ)(s:WithTop ℕ∞):
    ContDiff ℝ s (profile b L n A):=by unfold profile; fun_prop
def term (b:Bool)(A:ℕ→ℝ)(L p k:ℕ)(y:ℝ):ℝ:=A k*(((k:ℝ)/L)^p*iteratedDeriv p (wave b) (((k:ℝ)/L)*y))
lemma term_deriv (b:Bool)(L p k:ℕ)(A:ℕ→ℝ)(y:ℝ):
    iteratedDeriv p (fun x:ℝ=>A k*wave b (((k:ℝ)/L)*x)) y=term b A L p k y:=by
  rw[iteratedDeriv_const_mul (by fun_prop),iteratedDeriv_comp_const_mul (wave_smooth ..)];rfl

theorem derivatives (b:Bool)(L n p:ℕ)(A:ℕ→ℝ)(y:ℝ):
    iteratedDeriv p (profile b L n A) y=∑k∈range n,term b A L p k y:=by
  induction n with
  | zero =>
    have no:profile b L 0 A=0:=by ext x;simp[profile]
    have eq0 (n:ℕ):iteratedDeriv n (0:ℝ→ℝ)=0:=by
      induction n with
      | zero=>rfl
      | succ n ih=>rw[iteratedDeriv_succ,ih];ext z;simp
    rw[no,eq0];simp
  | succ n ih =>
    have id:profile b L (n+1) A = profile b L n A + (fun x:ℝ=>A n*wave b (((n:ℝ)/L)*x)):=by
      ext x; simp[profile,Finset.sum_range_succ]
    rw[id,iteratedDeriv_add ((smooth_profile ..).contDiffAt) (by fun_prop),ih,term_deriv,Finset.sum_range_succ]
lemma bound_term (b:Bool)(L p k:ℕ)(A:ℕ→ℝ)(y:ℝ):
    |term b A L p k y| ≤ |A k| *((k:ℝ)/L)^p:=by
  have w: |iteratedDeriv p (wave b) (((k:ℝ)/L)*y)|≤1:=by
    cases b
    · exact (SphereCert.Support.trig_deriv_bound _ _).2
    · exact (SphereCert.Support.trig_deriv_bound _ _).1
  unfold term;rw[abs_mul,abs_mul,abs_of_nonneg (show 0≤((k:ℝ)/L)^p by positivity)]
  have g:=mul_le_mul_of_nonneg_left w (show 0≤((k:ℝ)/L)^p by positivity)
  rw[mul_one] at g;exact mul_le_mul_of_nonneg_left g (abs_nonneg _)

/-- Uniform derivative estimate for the actual finite cosine or sine profile,
on a physical interval of length πL. Zero frequency of a sine series is omitted. -/
theorem bernstein (b:Bool)(L p:ℕ)(lp:0<L)(A:ℕ→ℝ)(zero:b=true → A 0=0)(y:ℝ):
    (iteratedDeriv p (profile b L L A) y)^2 ≤
     2/π*(∫x in (0:ℝ)..π*L,(profile b L L A x)^2):=by
  let E:=∑k∈range L,(A k)^2
  let E':=∑k∈range L,(A k)^2*weight b k
  have d:=Transition.derivative_energy L p lp A (fun k=>term b A L p k y) (fun k _=>bound_term b L p k A y)
  have e0:0≤E:=sum_nonneg (fun k _=>sq_nonneg _)
  have d0:0<(L:ℝ):=by exact_mod_cast lp
  have du:(L:ℝ)/(2*p+1)≤L:=by apply (div_le_iff₀ (by positivity)).2; nlinarith[mul_nonneg d0.le (Nat.cast_nonneg p:0≤(p:ℝ))]
  have e:π/2*E≤E':=by
    dsimp[E,E'];rw[Finset.mul_sum];apply sum_le_sum;intro k _
    by_cases k0:k=0
    · subst k;cases b
      · simp[weight];nlinarith[mul_nonneg pi_pos.le (sq_nonneg (A 0))]
      · simp[weight,zero rfl]
    · simp[weight,k0,mul_comm]
  rw[derivatives,physical_energy b L L lp A]
  apply d.trans
  change (L:ℝ)/(2*p+1)*E ≤ 2/π*((L:ℝ)*E')
  have q:=mul_le_mul_of_nonneg_right du e0
  have z:=mul_le_mul_of_nonneg_left e d0.le
  calc _≤(L:ℝ)*E:=q
       _≤(2*((L:ℝ)*E'))/π := (le_div_iff₀ pi_pos).2 (by nlinarith only[z])
       _=_:=by ring

theorem taylor_vanishing (p:ℕ){F:ℝ→ℝ}{A:ℝ}(smooth:ContDiff ℝ p F)
    (zeros:∀j<p,iteratedDeriv j F 0=0)(bd:∀y,(iteratedDeriv p F y)^2≤A){x:ℝ}(hx:0≤x):
    (F x)^2 ≤ A/(p.factorial:ℝ)^2*x^(2*p):=by
  cases p with
  | zero => simpa using bd x
  | succ k =>
    by_cases eq:x=0
    · subst x;have z:=zeros 0 (by omega);simp at z;simp[z]
    · have pos:0<x:=lt_of_le_of_ne hx (Ne.symm eq)
      have pl:taylorWithinEval F k (Icc 0 x) 0 x=0:=by
        rw[taylor_within_apply];apply sum_eq_zero;intro j hj
        have lt:j<k+1:=mem_range.mp hj
        rw[iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc pos) (smooth.of_le (by exact_mod_cast lt.le)).contDiffAt ⟨le_rfl,hx⟩,zeros j lt,smul_zero]
      obtain ⟨y,_,h⟩:=taylor_mean_remainder_lagrange_iteratedDeriv pos smooth.contDiffOn
      rw[pl,sub_zero,sub_zero] at h
      rw[h,div_pow,mul_pow,←pow_mul,Nat.mul_comm 2 (k+1)]
      convert mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right (bd y) (sq_nonneg _)) (pow_nonneg hx ((k+1)*2)) using 1 <;> ring
end
end SphericalDesigns.Construction.MeridianFourier
