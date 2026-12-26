import SphericalDesigns.Dense.Adjoint

/-! Convert the last integer inequality for the chart into the
two-part Cauchy-Schwarz budget used in the fixed point argument. -/
namespace SphericalDesigns.Dense
open Finset Real
open scoped RealInnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

def allowance (A : Chart) := (300000+217*(A.r:ℝ)^2)/10^9
def Spot.unitPrice (g : Spot) : ℝ := if g.q < 110 then 1/√(g.w:ℝ) else 0

variable {A : Chart} {g : Spot} {L t : ℕ}

lemma Layout.radius_pos (h : Layout A) : 0 < radius A := by
  have := h.small
  unfold radius;positivity

lemma allowance_le (A : Chart) : 3/10000 + √3/8*radius A^2 ≤ allowance A := by
  have a : √3/8 ≤ 217/1000 := by
    have := sq_sqrt (by norm_num : (0:ℝ) ≤ 3)
    nlinarith only [this,sq_nonneg (√3-217/125)]
  refine (add_le_add le_rfl (mul_le_mul_of_nonneg_right a (sq_nonneg _))).trans_eq ?_
  unfold allowance radius;ring

lemma Placed.cost (h : Placed L g) : g.unitPrice^2 ≤ (g.cost:ℝ)/10^12 := by
  unfold Spot.unitPrice Spot.cost
  split
  next s =>
    have p : 0 < (g.w:ℝ) := by exact_mod_cast h.paid s
    have e := Nat.lt_mul_div_succ (10^12) (h.paid s)
    rw [div_pow,sq_sqrt p.le,one_pow,div_le_div_iff₀ p (by positivity),one_mul,mul_comm _ (g.w:ℝ)]
    exact_mod_cast e.le
  · simp

lemma Placed.fee (h : Placed L g) (y : Rows t) :
    g.unitPrice*(√(g.w:ℝ)*fee g y) = fee g y := by
  by_cases s : g.q < 110
  · have p : 0 < (g.w:ℝ) := by exact_mod_cast h.paid s
    rw [Spot.unitPrice,if_pos s,←mul_assoc,div_mul_cancel₀ _ (sqrt_pos.mpr p).ne',one_mul]
  · simp [Spot.unitPrice,s,Dense.fee,Spot.primary]

lemma Layout.numeric (h : Layout A) :
    allowance A ^ 2 / delta A + ((A.spots.map Spot.cost).sum:ℝ)/10^12 ≤ radius A^2 := by
  have z := h.funds
  simp only [fitsRadius,decide_eq_true_eq] at z
  have e : 100*(A.L:ℝ)^2*(300000+217*(A.r:ℝ)^2)^2+
      (A.margin:ℝ)*(A.spots.map Spot.cost).sum*10^6 ≤ (A.margin:ℝ)*(A.r:ℝ)^2*10^12 := by
    exact_mod_cast z
  have := h.pos
  have p := h.lp
  unfold allowance radius delta
  field_simp
  linarith only [e]

def outlay (A : Chart) : Unit ⊕ Layer A → ℝ :=
  Sum.elim (fun _ => allowance A/√(delta A)) (fun j => (A.atLayer j).unitPrice)

lemma Layout.affordable (h : Layout A) : ∑ i, outlay A i ^ 2 ≤ radius A^2 := by
  refine le_trans ?_ h.numeric
  rw [Fintype.sum_sum_type,Fintype.sum_unique]
  simp only [outlay,Sum.elim_inl,Sum.elim_inr,div_pow,sq_sqrt h.delta_pos.le]
  rw [at_sum,Nat.cast_sum,sum_div]
  exact add_le_add le_rfl (sum_le_sum fun j _ => (h.place j).cost)

def response (A : Chart) (y : Rows t) : Unit ⊕ Layer A → ℝ :=
  Sum.elim (fun _ => √(delta A)*‖y‖) (fun j => √((A.atLayer j).w:ℝ)*fee (A.atLayer j) y)

def surcharge (A : Chart) (y : Rows t) := ∑ j, fee (A.atLayer j) y

lemma Layout.response_sq (h : Layout A) (y : Rows t) :
    ∑ i, response A y i ^ 2 = delta A*‖y‖^2+reserve A y := by
  rw [Fintype.sum_sum_type,Fintype.sum_unique]
  simp only [response,Sum.elim_inl,Sum.elim_inr,mul_pow,sq_sqrt h.delta_pos.le,
    sq_sqrt (Nat.cast_nonneg _),reserve]

lemma Layout.pair_cost (h : Layout A) (y : Rows t) :
    ∑ i, outlay A i * response A y i = allowance A*‖y‖+surcharge A y := by
  rw [Fintype.sum_sum_type,Fintype.sum_unique]
  simp only [response,outlay,Sum.elim_inl,Sum.elim_inr,surcharge]
  rw [←mul_assoc,div_mul_cancel₀ _ (sqrt_pos.mpr h.delta_pos).ne']
  exact congrArg (_+·) (sum_congr rfl fun j _ => (h.place j).fee y)

theorem Ready.funded {D F : Data} {ps : List Plan} (z : Ready A D F ps) (e : A.L=t+1)
    (y : Rows t) : allowance A*‖y‖+surcharge A y ≤ radius A * ‖((jacobian t A)†) y‖ := by
  have h := layout z.geo
  have j := sum_mul_sq_le_sq_mul_sq univ (outlay A) (response A y)
  rw [h.pair_cost,h.response_sq] at j
  have p := j.trans (mul_le_mul h.affordable (z.lower e y)
    (by rw [←h.response_sq];exact sum_nonneg fun _ _ => sq_nonneg _) (sq_nonneg _))
  rw [←mul_pow] at p
  exact le_of_sq_le_sq p (mul_nonneg h.radius_pos.le (norm_nonneg _))

end
end SphericalDesigns.Dense
