import SphericalDesigns.Low.Displacement

/-! Scalar comparison for the physical rings. For a single absolute
order the weight of either site before allocation is twice its population. -/
namespace SphericalDesigns.Construction.Low
open Real Finset Transition MeridianFourier SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Window PolarSampling
noncomputable section
set_option maxHeartbeats 1100000

def live (i : Fin 4) (n : ℕ) := (range (2*n+1)).filter (keptAt i n)
def outer (i : Fin 4) (n : ℕ) (q : ℕ → ℕ) (a b : ℕ → ℝ) (V : ℝ → ℝ) : ℝ :=
  ∑ j ∈ live i n, 2*q j * (V (a j)+V (b j))

variable {L n j : ℕ} {row : Fin 26} {X Y a b : ℕ → ℝ} {i : Fin 4}

lemma mem_live : j ∈ live i n ↔ keptAt i n j := by
  simp only [live,mem_filter,mem_range]
  exact ⟨And.right,fun k => ⟨by have := k.1; omega,k⟩⟩

lemma outer_nonneg {V : ℝ → ℝ} (q : ℕ → ℕ) (hp : ∀ x, 0 ≤ V x) :
    0 ≤ outer i n q a b V :=
  sum_nonneg fun _ _ => mul_nonneg (by positivity) (add_nonneg (hp _) (hp _))

def pick (a b : ℕ → ℝ) (u : Bool) := if u then a else b

lemma Close.offset (h : Close i L n a b) (k : keptAt i n j) (u : Bool) :
    |pick a b u j - (centerAt L (2*n+1) j+sideOffset u)| ≤ 26/1000 := by
  cases u
  · simpa only [pick,sideOffset,Bool.false_eq_true,if_false,sub_eq_add_neg] using (h j k).2
  · exact (h j k).1

lemma Close.gap (h : Close i L n a b) (k : keptAt i n j) (u : Bool) :
    |pick a b u j - centerAt L (2*n+1) j| ≤ 3/5 := by
  have d := abs_le.mp (h.offset k u)
  have e : |sideOffset u| ≤ 1/2 := by cases u <;> norm_num [sideOffset]
  rw [abs_le]
  constructor <;> linarith only [d.1,d.2,(abs_le.mp e).1,(abs_le.mp e).2]

def portion (i : Fin 4) (L : ℕ) (V : ℝ → ℝ) : ℝ :=
  ∫ y in polarLimit L i..π*L-polarLimit L i, weight L y * V y

def allY (L : ℕ) (V : ℝ → ℝ) : ℝ := ∫ y in (0:ℝ)..π*L, V y

def WindowBound (i : Fin 4) (L n : ℕ) (q : ℕ → ℕ) (a b : ℕ → ℝ) (V : ℝ → ℝ) : Prop :=
  106/1000*(98/100)^2 * portion i L V ≤ outer i n q a b V + 4*(loss i:ℝ)*allY L V

theorem scalar (g : Counts.Grid L n row) (large : 1000 ≤ L) (close : Close i L n a b)
    (s : Bool) {p : ℕ} (pL : p ≤ L) (A : ℕ → ℝ) :
    WindowBound i L n (Counts.q L n row) a b (fun y => (profile s L p A y)^2) := by
  let M := 2*n+1
  let V := fun y => (profile s L p A y)^2
  let q := Counts.q L n row
  let h := mesh L M
  let c := fun j : Bool × Fin M => centerAt L M j.2+sideOffset j.1
  let Y := fun j : Bool × Fin M => pick a b j.1 j.2
  let d := fun j => Y j - c j
  let W := fun j => if keptAt i n j.2 then V (Y j)*weightedWindow L (border i) (Y j) else 0
  let B := fun j => if keptAt i n j.2 then 2*q j.2*V (Y j) else 0
  have vp : ∀ y, 0 ≤ V y := fun _ => sq_nonneg _
  have ll : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  have h0 : 0 ≤ h := g.mesh_product.1.le
  have I : 0 ≤ allY L V :=
    intervalIntegral.integral_nonneg (by positivity) (fun y _ => vp y)
  have E : 0 ≤ (loss i:ℝ)*allY L V := mul_nonneg (loss_pos i) I
  by_cases short : π*L/2 ≤ (τ (g1 i):ℝ) / (inflation:ℝ)
  · have zero : portion i L V = 0 := by
      rw [portion,polarLimit,min_eq_left short,show π*(L:ℝ)-π*L/2 = π*L/2 by ring,
        intervalIntegral.integral_same]
    change _ * portion i L V ≤ outer i n q a b V + 4*(loss i:ℝ)*allY L V
    rw [zero,mul_zero]
    exact add_nonneg (outer_nonneg q vp) (by linarith only [E])
  have cu : border i+130 ≤ polarLimit L i := by
    rw [polarLimit,min_eq_right (le_of_not_ge short)]
    exact border_fit i
  have core : polarLimit L i ≤ π*L-polarLimit L i := by
    have e : polarLimit L i ≤ π*L/2 := min_le_left .. 
    linarith only [e]
  have wide : border i ≤ π*L-border i := by linarith only [cu,core]
  have r := g.ratios
  have shift (j) (hj : keptAt i n j.2) : |d j| ≤ 26/1000 := close.offset hj _
  have H := center_rings cu ll r.1 pL r.2.1 (by linarith only [r.2.2,pi_gt_three])
    (by linarith only [g.spacing.1]) g.spacing.2 core s A d shift
  have eq (j) : c j+d j = Y j := add_sub_cancel .. 
  change 106/1000*(98/100)*portion i L V ≤ h/2*
    (∑ j : Bool × Fin M, if keptAt i n j.2 then
       V (c j+d j) * weightedWindow L (border i) (c j+d j) else 0) +
    4*(loss i:ℝ)*allY L V at H
  simp only [eq] at H
  have each (j : Bool × Fin M) : 98/100*(h/2) * W j ≤ B j := by
    dsimp only [W,B]
    by_cases k : keptAt i n j.2
    · simp only [if_pos k]
      have e := factor_window k large g.spacing.1 g.spacing.2 g.counts wide
        (close.gap k j.1)
      change 98/100*h*weightedWindow L (border i) (Y j) ≤ 4*q j.2 at e
      linarith only [mul_le_mul_of_nonneg_right e (vp (Y j))]
    · simp [k]
  have total := sum_le_sum (s:=univ) (fun j _ => each j)
  rw [← mul_sum] at total
  have EB : ∑ j, B j = outer i n q a b V := by
    dsimp only [B,Y,outer,live]
    rw [Fintype.sum_prod_type,Fintype.sum_bool,←sum_add_distrib,sum_filter,
      ← Fin.sum_univ_eq_sum_range]
    apply sum_congr rfl
    intro j _
    by_cases k : keptAt i n j <;> simp [pick,k,mul_add]
  rw [EB] at total
  change _ ≤ h/2*(∑ j, W j)+4*(loss i:ℝ)*allY L V at H
  change 106/1000*(98/100)^2*portion i L V ≤ outer i n q a b V + 4*(loss i:ℝ)*allY L V
  linarith only [H,total,E]

end
end SphericalDesigns.Construction.Low
