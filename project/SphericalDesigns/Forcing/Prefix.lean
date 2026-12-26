import SphericalDesigns.Forcing.Site
import SphericalDesigns.Deficit.Initial

/-! Retain the two common scale errors of all 21 prescribed prefixes.
The remainder is bounded before summation, using both sinc factors. -/
namespace SphericalDesigns.Construction.Forcing
open SphericalDesigns.Wind SphericalDesigns.Mask.Coefficients
open Real Finset Counts Projector Transition.Geom SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 65536

lemma sinc_cost {x y : ℝ} (p : 0 < x) (q : x ≤ y) :
    |sin x/x*(sin y/y) - (1-(x^2+y^2)/6)| ≤ y^4/20 := by
  have t (a : ℝ) (s : 0 < a) : 0 ≤ 1-sin a/a ∧ 1-sin a/a ≤ a^2/6 := by
    constructor
    · exact sub_nonneg.mpr ((div_le_one s).mpr (sin_le s.le))
    · rw [sub_le_comm,le_div_iff₀ s]
      linarith only [sin_after_cubic s.le]
  have l := t x p
  have r := t y (p.trans_le q)
  have ux := abs_le.mp (Deficit.small_sinc p)
  have uy := abs_le.mp (Deficit.small_sinc (p.trans_le q))
  have xy := mul_le_mul (l.2.trans (by gcongr)) r.2 r.1
    (show 0 ≤ y^2/6 by positivity)
  have xy' := mul_nonneg l.1 r.1
  have pw := pow_le_pow_left₀ p.le q 4
  rw [abs_le]
  constructor <;> linarith only [pw,ux.1,ux.2,uy.1,uy.2,xy,xy',show 0 ≤ y^4 by positivity]

def t (j : ℕ) : ℚ := (j:ℚ)+3/4
def v (j : ℕ) := t j/2
def c (j : ℕ) := v j * ((t j)^2+1/16)
def e (j : ℕ) := v j*(5941/1000)^2*(5941/1000*t j/1000)^4/20

variable {L n j : ℕ} {i : Fin 26}

lemma mass_error (g : Grid L n i) (big : 1000 ≤ L) (j : ℕ) :
    let h := mesh L (2*n+1)
    |nominalMass L n j - ((v j:ℝ)*h^2 - (c j:ℝ)*(h^4/(6*L^2)))| ≤ (e j:ℝ) := by
  intro h
  have lp := g.positive
  have hp : 0 < h := g.mesh_product.1
  have hu : h ≤ 5941/1000 := g.spacing.2
  have z : 1000 ≤ (L:ℝ) := by exact_mod_cast big
  let u := (j:ℝ)+3/4
  have up : 0 < u := by unfold u; positivity
  let x := h/(4*L)
  let y := h*u/L
  have xp : 0 < x := by unfold x;positivity
  have yp : 0 < y := by unfold y;positivity
  have xy : x ≤ y := by
    rw [show x=h*(1/4)/L by unfold x;ring]
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
      (by unfold u;linarith only [Nat.cast_nonneg (α:=ℝ) j]) hp.le) lp.le
  have base : nominalMass L n j = (u/2*h^2)*(sin x/x*(sin y/y)) := by
    rw [nominalMass,centerWeight,wScale,center_eq]
    change 2*(L:ℝ)*sin x*((L:ℝ)*sin y) = _
    field_simp
    unfold x y
    field_simp
    <;> ring
  have lead : (v j:ℝ)*h^2 - (c j:ℝ)*(h^4/(6*L^2)) =
      (u/2*h^2)*(1-(x^2+y^2)/6) := by
    unfold c v t x y u
    push_cast
    ring
  rw [base,lead,←mul_sub,abs_mul,abs_of_pos (show 0 < u/2*h^2 by positivity)]
  refine (mul_le_mul_of_nonneg_left (sinc_cost xp xy) (by positivity : 0 ≤ u/2*h^2)).trans ?_
  unfold e v t
  push_cast
  rw [show ((j:ℝ)+3/4) = u by rfl]
  unfold y
  change u/2*h^2*((h*u/(L:ℝ))^4/20) ≤ u/2*(5941/1000)^2*(5941/1000*u/1000)^4/20
  rw [←mul_div_assoc]
  gcongr

def cum (f : ℕ → ℚ) : ℕ → ℚ
  | 0 => 0
  | j+1 => cum f j + f j

lemma cum_cast (f : ℕ → ℚ) (j : ℕ) :
    (cum f j:ℝ) = ∑ k ∈ range j, (f k:ℝ) := by
  induction j with
  | zero => simp [cum]
  | succ j ih => simp only [cum, Rat.cast_add,ih,sum_range_succ]

theorem prefix_error (g : Grid L n i) (big : 1000 ≤ L) (j : ℕ) :
    let h := mesh L (2*n+1)
    |idealPrefix L n j - ((cum v j:ℝ)*h^2 - (cum c j:ℝ)*(h^4/(6*L^2)))| ≤ (cum e j:ℝ) := by
  intro h
  rw [idealPrefix,cum_cast,cum_cast,cum_cast,sum_mul,sum_mul,←sum_sub_distrib,←sum_sub_distrib]
  exact (abs_sum_le_sum_abs ..).trans (sum_le_sum fun k _ => mass_error g big k)

end
end SphericalDesigns.Construction.Forcing
