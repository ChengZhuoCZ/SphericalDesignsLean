import SphericalDesigns.Bessel.Flux

/-! Exponential tail estimate without complex contour shifts. We cap
the squared weight r^(2j) at j=n. Its derivative is a finite sum of
the fluxes found in Flux.lean, even for the full projection error.
Here r=9/5. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset Set MeridianFourier
noncomputable section
set_option maxHeartbeats 1050000

def wt (j : ℕ) : ℝ := (81/25)^j
def rate : ℝ := B*(56/45)
def inner (n : ℕ) (x : ℝ) := ∑ j ∈ range n, wt j * mass j x
def cap (n : ℕ) (x : ℝ) := inner n x + wt n * tail n x
def edge (n : ℕ) (x : ℝ) := (n:ℝ)*wt n*J n x ^ 2
def flow (n : ℕ) (x : ℝ) := ∑ j ∈ range n, (wt (j+1)-wt j) * flux (j+1) x

lemma wt_pos (j : ℕ) : 0 < wt j := by unfold wt; positivity
lemma rate_pos : 0 < rate := mul_pos B_pos (by norm_num)

lemma inner_step (n : ℕ) (x : ℝ) : inner (n+1) x = inner n x + wt n * mass n x := by
  rw [inner,inner,sum_range_succ]

lemma cap_step (n : ℕ) (x : ℝ) :
    cap (n+1) x = cap n x + (wt (n+1) - wt n)*tail (n+1) x := by
  rw [cap,cap,inner_step,tail_step]
  ring

lemma cap_init (n : ℕ) : cap n 0 = 1 := by
  induction n with
  | zero => simp [cap,inner,tail,wt]
  | succ n ih => rw [cap_step,origin_tail,mul_zero,add_zero,ih]

lemma cap_diff (n : ℕ) (x : ℝ) : HasDerivAt (cap n) (flow n x) x := by
  induction n with
  | zero =>
    have e : cap 0 = fun _ => 1 := by ext; simp [cap,inner,tail,wt]
    simpa [e,flow] using hasDerivAt_const x (1:ℝ)
  | succ n ih =>
    rw [show cap (n+1) = fun z => cap n z + (wt (n+1)-wt n)*tail (n+1) z
      from funext (cap_step n),flow,sum_range_succ]
    exact ih.add ((tail_diff (n+1) x).const_mul _)

lemma edge_le (n : ℕ) (x : ℝ) : edge n x ≤ wt n * tail n x := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (mass_le n x) (wt_pos n).le)
  rw [edge,mass,dim]
  have p := wt_pos n
  linarith only [show 0 ≤ (((n:ℝ)+1)*wt n*J n x ^ 2) by positivity]

lemma single_flux (n : ℕ) (x : ℝ) :
    (wt (n+1)-wt n)*flux (n+1) x + rate*edge n x ≤
      rate*(wt n*mass n x + edge (n+1) x) := by
  have w : wt (n+1) = wt n * (81/25) := pow_succ ..
  have p := wt_pos n
  have b := B_pos
  rw [next_flux,edge,edge,w,rate,mass,dim]
  push_cast
  have e : 0 ≤ B*((n:ℝ)+1)*wt n*(J n x - 9/5*J (n+1) x)^2 := by positivity
  linarith only [e]

lemma flow_le (n : ℕ) (x : ℝ) : flow n x ≤ rate*(inner n x + edge n x) := by
  induction n with
  | zero => simp [flow,inner,edge]
  | succ n ih =>
    rw [inner_step,flow,sum_range_succ]
    unfold flow at ih
    linarith only [ih,single_flux n x]

lemma cap_le (n : ℕ) (x : ℝ) : flow n x ≤ rate*cap n x :=
  (flow_le n x).trans (mul_le_mul_of_nonneg_left (add_le_add_left (edge_le n x) _) rate_pos.le)

lemma cap_exp (n : ℕ) {x : ℝ} (lo : 0 ≤ x) : cap n x ≤ exp (rate*x) := by
  let F := fun y => cap n y * exp (-(rate*y))
  have d (y : ℝ) : HasDerivAt F ((flow n y - rate*cap n y)*exp (-(rate*y))) y := by
    convert (cap_diff n y).mul (((hasDerivAt_id' y).const_mul rate).neg.exp) using 1
    simp only [Pi.neg_apply]
    ring
  have m : AntitoneOn F (Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici _)
    · exact fun y _ => (d y).continuousAt.continuousWithinAt
    · exact fun y _ => (d y).differentiableAt.differentiableWithinAt
    · intro y _
      rw [(d y).deriv]
      exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (cap_le _ _)) (exp_pos _).le
  have t := m (left_mem_Ici) lo lo
  simp only [F,cap_init,mul_zero,exp_zero,exp_neg,← div_eq_mul_inv] at t
  simpa using (div_le_iff₀ (exp_pos _)).mp t

theorem exp_tail (n : ℕ) {x : ℝ} (lo : 0 ≤ x) :
    tail n x ≤ exp (rate*x) / wt n := by
  rw [le_div_iff₀ (wt_pos _),mul_comm]
  exact (le_add_of_nonneg_left (show 0 ≤ inner n x from
    sum_nonneg fun j _ => mul_nonneg (wt_pos j).le (mass_pos j x))).trans (cap_exp n lo)

end
end SphericalDesigns.Construction.Bessel
