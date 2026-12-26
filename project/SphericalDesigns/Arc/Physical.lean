import SphericalDesigns.Arc.Coordinates

/-! The scalar row inequality as a formula in the actual real
meridional and azimuthal components. The order of the two sites can
be reversed independently at each pole. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Low Bessel
noncomputable section
set_option maxHeartbeats 1400000

def direction (south e : Bool) := if e then (1:ℝ) else Low.dir south
def Fits (C : Box) (x y : ℝ) : Prop :=
  ∃ δ s, Inside C δ s ∧
    ((x = C.t+(δ+s) ∧ y = C.t+(δ-s)) ∨ (y = C.t+(δ+s) ∧ x = C.t+(δ-s)))

def spacing (x y : ℝ) := |x-y|/2

def Permits (R : Row) (L n d : ℕ) (e i : Bool) (x y W : ℝ) :=
  R.east = e ∧ R.diff = i ∧ R.η = epsilon e ∧ Fits R.box x y ∧
    R.W ≤ W*common L n d e ^ 2*scale (spacing x y) i ^ 2

lemma direction_sq (south e : Bool) : direction south e ^ 2 = 1 := by
  cases south <;> cases e <;> norm_num [direction,Low.dir]

lemma pm_swap (i : Bool) (a c : ℝ) : pm i a c ^ 2 = pm i c a ^ 2 := by
  unfold pm
  split <;> ring

lemma spacing_eq (C : Box) (δ s : ℝ) (h : Inside C δ s) :
    spacing (C.t+(δ+s)) (C.t+(δ-s)) = s := by
  rw [spacing,show C.t+(δ+s)-(C.t+(δ-s)) = 2*s by ring,abs_of_nonneg (mul_nonneg
    (by norm_num) h.sp)]
  ring

lemma spacing_swap (x y : ℝ) : spacing y x = spacing x y := by rw [spacing,spacing,abs_sub_comm]

variable {m k L n d : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {south : Bool} {A : ℕ → ℝ}
    {x y a c W : ℝ} {e i : Bool} {r : Fin 4} {R : Row}

lemma recover (g : Counts.Grid L n row) (big : 1000 ≤ L) (hd : d < 304)
    (sp : Spectrum m L n v south A) (e : Bool) (a : ℝ)
    (near : Near L n d (relative L n south a)) :
    let x := relative L n south a
    common L n d e * (adjust L n d e x * field L n m A e 0 x) =
      direction south e * comp m L v e a := by
  intro x
  rw [sp.field_eq g]
  cases e
  · simp only [common,adjust,direction,Bool.false_eq_true,if_false,V,x,relative_turn g,one_mul]
  · have h : 0 < sinc (Arc.angle L n x) := near.positive g big hd
    have b := (near_center L n d).positive g big hd
    simp only [direction,common,adjust,if_true,one_mul,G,H]
    rw [show turn L south (β L n*x) = a from relative_turn g south a]
    change _ * (_ * (sinc (Arc.angle L n x)*_)) = _
    field_simp

lemma scale_pm {l t u w z v : ℝ} (i : Bool) (l0 : l^2 = 1)
    (a : t*u = l*z) (b : t*w = l*v) : t^2 * pm i u w ^ 2 = pm i z v ^ 2 := by
  have h : t*pm i u w = l*pm i z v := by
    unfold pm
    split <;> linarith only [a,b]
  rw [←mul_pow,h,mul_pow,l0,one_mul]

lemma Row.sites (g : Counts.Grid L n row) (big : 1000 ≤ L) (hd : d < 304)
    (sp : Spectrum m L n v south A) (rules : R.Rules r) (η : R.η = epsilon R.east)
    (hx : Near L n d x) (hy : Near L n d y) (fits : Fits R.box x y)
    (cost : R.W ≤ W*scale (spacing x y) R.diff ^ 2) :
    let val := fun z => adjust L n d R.east z * field L n m A R.east 0 z
    R.value m (degree r) (vector L n A) - R.debit m * Bessel.size L n A ≤
      W * pm R.diff (val x) (val y) ^ 2 := by
  intro val
  have p := hx.error g big hd R.east
  have q := hy.error g big hd R.east
  rw [←η] at p q
  obtain ⟨δ,s,h,eq⟩ := fits
  rcases eq with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rw [spacing_eq _ _ _ h] at cost
    exact Row.weighted rules h p q sp g cost
  · rw [spacing_swap,spacing_eq _ _ _ h] at cost
    rw [pm_swap]
    exact Row.weighted rules h q p sp g cost

theorem physical (g : Counts.Grid L n row) (big : 1000 ≤ L) (hd : d < 304)
    (sp : Spectrum m L n v south A) (rules : R.Rules r)
    (ha : Near L n d (relative L n south a)) (hc : Near L n d (relative L n south c))
    (spec : Permits R L n d e i (relative L n south a) (relative L n south c) W) :
    R.value m (degree r) (vector L n A) - R.debit m * Bessel.size L n A ≤
      W * pm i (comp m L v e a) (comp m L v e c) ^ 2 := by
  obtain ⟨rfl,rfl,η,f,t⟩ := spec
  refine (Row.sites g big hd sp rules η ha hc f t).trans_eq ?_
  dsimp only
  rw [mul_assoc,scale_pm _ (direction_sq south R.east)
    (recover g big hd sp _ _ ha) (recover g big hd sp _ _ hc)]

end
end SphericalDesigns.Construction.Arc
