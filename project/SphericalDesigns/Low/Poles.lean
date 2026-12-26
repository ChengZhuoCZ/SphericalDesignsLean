import SphericalDesigns.Low.Scale

/-! Physical energy and the two fields on each rescaled polar arc.
The variable y is local distance from the chosen pole. -/
namespace SphericalDesigns.Construction.Low
open Real Transition MeridianFourier SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1200000

def dir (s : Bool) : ℝ := if s then -1 else 1
def turn (L : ℕ) (s : Bool) (y : ℝ) : ℝ := if s then π*L-y else y

variable {L n m k : ℕ} {row : Fin 26}

def V (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (x : ℝ) : ℝ :=
  dir s * comp m L v false (turn L s (β L n*x))

def H (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (x : ℝ) : ℝ :=
  comp m L v true (turn L s (β L n*x))

def G (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (x : ℝ) : ℝ :=
  sinc (β L n*x/L)*H m L n v s x

def arcDensity (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (x : ℝ) : ℝ :=
  x*((V m L n v s x)^2+(G m L n v s x)^2)

def arc (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (T : ℝ) : ℝ :=
  ∫ x in (0:ℝ)..T, arcDensity m L n v s x

def phys (m L : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (y : ℝ) : ℝ :=
  PolarSampling.weight L y * energy m L v (turn L s y)

lemma turn_cont (L : ℕ) (s : Bool) : Continuous (turn L s) := by
  unfold turn; cases s <;> simp only [Bool.false_eq_true,if_false,if_true] <;> fun_prop

lemma phys_cont (top : m+1+k < L) (v : Fin (k+1) → ℝ) (s : Bool) :
    Continuous (phys m L v s) :=
  (weight_cont _).mul ((energy_cont top v).comp (turn_cont L s))

lemma arc_cont (top : m+1+k < L) (n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) :
    Continuous (arcDensity m L n v s) := by
  have t := (turn_cont L s).comp (continuous_const.mul continuous_id : Continuous (fun x => β L n*x))
  have vh : Continuous (V m L n v s) := continuous_const.mul ((comp_cont top v false).comp t)
  have hh : Continuous (H m L n v s) := (comp_cont top v true).comp t
  have gh : Continuous (G m L n v s) :=
    (continuous_sinc.comp ((continuous_const.mul continuous_id).div_const _)).mul hh
  exact continuous_id.mul ((vh.pow 2).add (gh.pow 2))

lemma phys_pos (lp : 0 < (L:ℝ)) (m : ℕ) (v : Fin (k+1) → ℝ) (s : Bool)
    {x : ℝ} (lo : 0 ≤ x) (hi : x ≤ π*L) : 0 ≤ phys m L v s x :=
  mul_nonneg (mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi
    (div_nonneg lo lp.le) ((div_le_iff₀ lp).mpr hi))) (energy_pos ..)

lemma phys_eq (lp : 0 < (L:ℝ)) (m n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (x : ℝ) :
    β L n * phys m L v s (β L n*x) =
    x * ((β L n)^2 * sinc (β L n*x/L) * ((V m L n v s x)^2+(H m L n v s x)^2)) := by
  have w (y : ℝ) : PolarSampling.weight L y = y * sinc (y/L) := by
    by_cases a : y = 0
    · simp [a,PolarSampling.weight]
    rw [PolarSampling.weight,sinc_of_ne_zero (div_ne_zero a lp.ne')]
    field_simp
  have e : dir s ^ 2 = 1 := by cases s <;> norm_num [dir]
  rw [phys,w,V,H,mul_pow,e,energy]
  ring

lemma coeff_compare {a b t x y : ℝ} (p : 0 ≤ t) (u : t ≤ 1)
    (lo : a ≤ b^2*t) (hi : a*b^2 ≤ t) :
    a*(b^2*t*(x^2+y^2)) ≤ x^2+(t*y)^2 ∧
      a*(x^2+(t*y)^2) ≤ b^2*t*(x^2+y^2) := by
  have mid := mul_le_mul_of_nonneg_right hi p
  have t2 : t^2 ≤ 1 := pow_le_one₀ p u
  have ab : a*b^2*t ≤ 1 := (mid.trans (by rw [←sq]; exact t2))
  have z : a*t^2 ≤ b^2*t := by
    have d := mul_le_mul_of_nonneg_right lo (sq_nonneg t)
    exact d.trans (mul_le_of_le_one_right (mul_nonneg (sq_nonneg _) p) t2)
  constructor
  · linarith only [mul_le_mul_of_nonneg_right ab (sq_nonneg x),
      mul_le_mul_of_nonneg_right mid (sq_nonneg y)]
  · linarith only [mul_le_mul_of_nonneg_right lo (sq_nonneg x),
      mul_le_mul_of_nonneg_right z (sq_nonneg y)]

theorem compare (g : Counts.Grid L n row) (i : Fin 4) (m : ℕ) (v : Fin (k+1) → ℝ)
    (s : Bool) {x : ℝ} (lo : 0 ≤ x) (hi : x ≤ (τ i:ℝ)) :
    (σ i:ℝ)*(β L n * phys m L v s (β L n*x)) ≤ arcDensity m L n v s x ∧
    (σ i:ℝ)*arcDensity m L n v s x ≤ β L n * phys m L v s (β L n*x) := by
  obtain ⟨p,a,b⟩ := factors g i lo hi
  obtain ⟨e,f⟩ := coeff_compare (x:=V m L n v s x) (y:=H m L n v s x) p (sinc_le_one _) a b
  rw [phys_eq g.positive,arcDensity,G]
  constructor <;> linarith only [mul_le_mul_of_nonneg_left e lo,mul_le_mul_of_nonneg_left f lo]

theorem interval (g : Counts.Grid L n row) (top : m+1+k < L) (v : Fin (k+1) → ℝ)
    (s : Bool) (i : Fin 4) {a : ℝ} (ap : 0 ≤ a) (ab : a ≤ (τ i:ℝ)) :
    let b := (τ i:ℝ)
    let A := arc m L n v s b-arc m L n v s a
    let B := ∫ y in β L n*a..β L n*b,phys m L v s y
    (σ i:ℝ)*B ≤ A ∧ (σ i:ℝ)*A ≤ B := by
  intro b
  let Q := arcDensity m L n v s
  let R := fun x => β L n * phys m L v s (β L n*x)
  have c : Continuous Q := arc_cont top n v s
  have d : Continuous R := continuous_const.mul
    ((phys_cont top v s).comp (continuous_const.mul continuous_id))
  have e : arc m L n v s b - arc m L n v s a = ∫ x in a..b,Q x := by
    rw [sub_eq_iff_eq_add',arc,arc]
    exact (intervalIntegral.integral_add_adjacent_intervals (c.intervalIntegrable ..)
      (c.intervalIntegrable ..)).symm
  have f : (∫ y in β L n*a..β L n*b, phys m L v s y) = ∫ x in a..b, R x := by
    rw [← intervalIntegral.smul_integral_comp_mul_left,smul_eq_mul,←intervalIntegral.integral_const_mul]
  dsimp only
  rw [e,f,← intervalIntegral.integral_const_mul,← intervalIntegral.integral_const_mul (σ i:ℝ)]
  constructor
  · exact intervalIntegral.integral_mono_on ab ((continuous_const.mul d).intervalIntegrable ..)
      (c.intervalIntegrable ..) fun x hx => (compare g i m v s (ap.trans hx.1) hx.2).1
  · exact intervalIntegral.integral_mono_on ab ((continuous_const.mul c).intervalIntegrable ..)
      (d.intervalIntegrable ..) fun x hx => (compare g i m v s (ap.trans hx.1) hx.2).2

end
end SphericalDesigns.Construction.Low
