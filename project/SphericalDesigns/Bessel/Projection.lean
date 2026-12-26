import SphericalDesigns.Bessel.Expansion

/-! Orthogonal projection onto the first n Legendre polynomials. All
identities are finite. Multiplication by z costs a single degree and
cannot increase the projection error with that extra degree. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 1000000

def coef (f : ℝ → ℝ) (j : ℕ) := prod (P j) f / 2
def cut (n : ℕ) (f : ℝ → ℝ) := series (range n) (fun j => dim j * coef f j)
def rem (n : ℕ) (f : ℝ → ℝ) := fun z => f z - cut n f z
def err (n : ℕ) (f : ℝ → ℝ) := prod (rem n f) (rem n f) / 2
def up (f : ℝ → ℝ) (z : ℝ) := z * f z

variable {f g h : ℝ → ℝ} {n j : ℕ}

@[fun_prop] lemma cut_cont (n : ℕ) (f : ℝ → ℝ) : Continuous (cut n f) := series_cont ..
@[fun_prop] lemma rem_cont (n : ℕ) (c : Continuous f) : Continuous (rem n f) :=
  c.sub (cut_cont ..)
@[fun_prop] lemma up_cont (c : Continuous f) : Continuous (up f) := continuous_id.mul c

lemma prod_pos (f : ℝ → ℝ) : 0 ≤ prod f f :=
  intervalIntegral.integral_nonneg (by norm_num) (fun z _ => mul_self_nonneg _)

lemma err_pos (n : ℕ) (f : ℝ → ℝ) : 0 ≤ err n f := div_nonneg (prod_pos _) (by norm_num)

lemma prod_sub (c : Continuous f) (d : Continuous g) (u : Continuous h) :
    prod f (fun z => g z - h z) = prod f g - prod f h := by
  simp only [prod,mul_sub]
  exact intervalIntegral.integral_sub ((c.mul d).intervalIntegrable ..)
    ((c.mul u).intervalIntegrable ..)

lemma prod_sub_left (c : Continuous f) (d : Continuous g) (u : Continuous h) :
    prod (fun z => f z - g z) h = prod f h - prod g h := by
  rw [symmetric,prod_sub u c d,symmetric h,symmetric h]

lemma perp (c : Continuous f) (hj : j < n) : prod (P j) (rem n f) = 0 := by
  unfold rem cut
  rw [prod_sub (continuous_P j) c (series_cont ..),basis_prod _ (mem_range.mpr hj),coef]
  have p := dim_pos j
  field_simp
  ring

lemma perp_cut (c : Continuous f) (g : ℝ → ℝ) (n : ℕ) : prod (cut n g) (rem n f) = 0 := by
  rw [cut,series_prod _ _ (rem_cont n c)]
  exact sum_eq_zero fun _ hj => mul_eq_zero_of_right _ (perp c (mem_range.mp hj))

lemma err_self (n : ℕ) (c : Continuous f) : 2 * err n f = prod f (rem n f) := by
  have h : prod (rem n f) (rem n f) = prod f (rem n f) - prod (cut n f) (rem n f) :=
    prod_sub_left c (cut_cont ..) (rem_cont n c)
  rw [err,h,perp_cut c]
  ring

theorem err_eq (n : ℕ) (c : Continuous f) :
    err n f = prod f f / 2 - ∑ j ∈ range n, dim j * coef f j ^ 2 := by
  apply mul_left_cancel₀ (by norm_num : (2:ℝ) ≠ 0)
  rw [err_self n c,show rem n f = fun z => f z - cut n f z from rfl,prod_sub c c (cut_cont ..),symmetric f (cut n f),cut,series_prod _ _ c]
  rw [mul_sub,mul_div_cancel₀ _ (by norm_num),mul_sum]
  congr 1
  apply sum_congr rfl
  intro j _
  unfold coef
  ring

lemma bonnet (j : ℕ) (z : ℝ) :
    dim j * z * P j z = j * P (j-1) z + ((j:ℝ)+1) * P (j+1) z := by
  cases j with
  | zero => simp [dim]
  | succ j =>
    simp only [dim,Nat.cast_add,Nat.cast_one,Nat.add_sub_cancel]
    linarith only [recurrence j z]

lemma shift (j : ℕ) (c : Continuous f) :
    dim j * prod (P j) (up f) =
    j * prod (P (j-1)) f + (j+1) * prod (P (j+1)) f := by
  simp only [prod,up,← intervalIntegral.integral_const_mul]
  rw [← intervalIntegral.integral_add ((continuous_const.mul ((continuous_P _).mul c)).intervalIntegrable ..)
    ((continuous_const.mul ((continuous_P _).mul c)).intervalIntegrable ..)]
  apply intervalIntegral.integral_congr
  intro z _
  linarith only [congrArg (fun x => x*f z) (bonnet j z)]

lemma perp_up (c : Continuous f) (hj : j < n) :
    prod (P j) (up (rem (n+1) f)) = 0 := by
  apply mul_left_cancel₀ (dim_pos j).ne'
  rw [shift _ (rem_cont _ c),perp c (by omega),perp c (by omega)]
  ring

lemma up_exchange (f g : ℝ → ℝ) : prod (up f) g = prod f (up g) := by
  exact intervalIntegral.integral_congr (fun z _ => by dsimp [up]; ring)

lemma rem_up (n : ℕ) (c : Continuous f) :
    prod (up (rem n f)) (rem (n+1) (up f)) = 2 * err (n+1) (up f) := by
  rw [up_exchange,show rem n f = fun z => f z - cut n f z from rfl,prod_sub_left c (cut_cont ..) (by fun_prop),← up_exchange,←err_self _ (up_cont c)]
  rw [cut,series_prod _ _ (by fun_prop)]
  rw [sum_eq_zero (fun j hj => mul_eq_zero_of_right _ (perp_up (up_cont c) (mem_range.mp hj))),sub_zero]

lemma prod_le (c : Continuous f) (u : Continuous g) :
    2 * prod f g ≤ prod f f + prod g g := by
  have h := prod_pos (fun z => f z - g z)
  rw [prod_sub_left c u (c.sub u),prod_sub c c u,prod_sub u c u,symmetric g f] at h
  linarith only [h]

lemma up_le (c : Continuous f) : prod (up f) (up f) ≤ prod f f := by
  refine intervalIntegral.integral_mono_on (by norm_num)
    (((up_cont c).mul (up_cont c)).intervalIntegrable ..) ((c.mul c).intervalIntegrable ..) ?_
  intro z hz
  have t : z^2 ≤ 1 := by nlinarith only [hz.1,hz.2]
  dsimp only [up]
  linarith only [mul_le_mul_of_nonneg_right t (mul_self_nonneg (f z))]

theorem err_up (n : ℕ) (c : Continuous f) : err (n+1) (up f) ≤ err n f := by
  have h := prod_le (up_cont (rem_cont n c)) (rem_cont (n+1) (up_cont c))
  rw [rem_up n c] at h
  unfold err at *
  linarith only [h,up_le (rem_cont n c)]

end
end SphericalDesigns.Construction.Bessel
