import SphericalDesigns.Low.Sampling
import SphericalDesigns.MeridionalNativeBudget

/-! A real, single-order field. The coefficients can include the factor
1/L. The east component is continued smoothly to the poles, including
order one. Moment evaluation on the physical rings never uses a pole. -/
namespace SphericalDesigns.Construction.Low
open Real Finset MeasureTheory Transition PolarSampling MeridianFourier SphericalDesigns.Polar
open SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1000000

variable {k L n m : ℕ} {row : Fin 26} {i : Fin 4} {a b : ℕ → ℝ}

def comp (m L : ℕ) (v : Fin (k+1) → ℝ) (e : Bool) :=
  if e then nativeEast m k v L else nativeNorth m k v L

def energy (m L : ℕ) (v : Fin (k+1) → ℝ) (y : ℝ) : ℝ :=
  (comp m L v false y)^2 + (comp m L v true y)^2

def nearY (i : Fin 4) (L : ℕ) (V : ℝ → ℝ) : ℝ :=
  (∫ y in (0:ℝ)..polarLimit L i, PolarSampling.weight L y * V y) +
  (∫ y in π*L-polarLimit L i..π*L, PolarSampling.weight L y * V y)

def fullY (L : ℕ) (V : ℝ → ℝ) : ℝ :=
  ∫ y in (0:ℝ)..π*L, PolarSampling.weight L y * V y

lemma weight_cont (L : ℕ) : Continuous (PolarSampling.weight L) := by unfold PolarSampling.weight; fun_prop

lemma component_band (top : m+1+k < L) (v : Fin (k+1) → ℝ) (e : Bool) :
    ∃ A : ℕ → ℝ, (sineParity m = true → A 0 = 0) ∧
      comp m L v e = profile (sineParity m) L L A := by
  cases e
  · have j := north_in_band m k v
    rw [sineParity,Bool.not_not] at j
    exact physical_representation j top
  · exact physical_representation (east_in_band m k v) (by omega)

lemma comp_cont (top : m+1+k < L) (v : Fin (k+1) → ℝ) (e : Bool) :
    Continuous (comp m L v e) := by
  obtain ⟨_,_,a⟩ := component_band top v e
  rw [a]
  exact cont_profile ..

lemma energy_cont (top : m+1+k < L) (v : Fin (k+1) → ℝ) : Continuous (energy m L v) :=
  ((comp_cont top v false).pow 2).add ((comp_cont top v true).pow 2)

lemma energy_pos (m L : ℕ) (v : Fin (k+1) → ℝ) (y : ℝ) : 0 ≤ energy m L v y :=
  add_nonneg (sq_nonneg _) (sq_nonneg _)

theorem full_energy (lp : 0 < L) (m : ℕ) (v : Fin (k+1) → ℝ) :
    fullY L (energy m L v) = (L:ℝ)^2 * (2*∑ j, (v j)^2) := by
  let F := fun θ => gradDensity m k v (cos θ)
  have eg (y : ℝ) : PolarSampling.weight L y * energy m L v y = PolarSampling.weight L y * (1*F (y/L)) := by
    by_cases s : sin (y/L) = 0
    · simp [PolarSampling.weight,s]
    · simp only [F,gradDensity_eval m k v _ s,energy,comp,if_true,Bool.false_eq_true,
        if_false,north_eval,east_eval v s,one_mul]
  unfold fullY
  simp_rw [eg]
  change (∫ y in (0:ℝ)..π*L, SphericalDesigns.Mask.Coefficients.wScale L y * (1*F (y/L))) = _
  rw [scaled_integral lp F 1,mul_one,←gradient_energy m k v,←projection_integral _ (gradDensity_cont ..)]

variable {V W : ℝ → ℝ}

lemma add_integral (h : Continuous V) (j : Continuous W) (L : ℕ) (u v : ℝ) :
    (∫ y in u..v, PolarSampling.weight L y * (V+W) y) =
      (∫ y in u..v, PolarSampling.weight L y * V y) + (∫ y in u..v, PolarSampling.weight L y * W y) := by
  simp only [Pi.add_apply,mul_add]
  exact intervalIntegral.integral_add (((weight_cont L).mul h).intervalIntegrable ..)
    (((weight_cont L).mul j).intervalIntegrable ..)

lemma all_add (h : Continuous V) (j : Continuous W) (L : ℕ) :
    allY L (V+W) = allY L V + allY L W :=
  intervalIntegral.integral_add (h.intervalIntegrable ..) (j.intervalIntegrable ..)

lemma near_add (h : Continuous V) (j : Continuous W) (L : ℕ) (i : Fin 4) :
    nearY i L (V+W) = nearY i L V + nearY i L W := by
  simp only [nearY,add_integral h j]
  ring

lemma outer_add (V W : ℝ → ℝ) (i : Fin 4) (n : ℕ) (q : ℕ → ℕ) (a b : ℕ → ℝ) :
    outer i n q a b (V+W) = outer i n q a b V + outer i n q a b W := by
  unfold outer
  rw [←sum_add_distrib]
  apply sum_congr rfl
  intro j _
  simp only [Pi.add_apply]
  ring

lemma WindowBound.add {q : ℕ → ℕ} (h : Continuous V) (j : Continuous W)
    (v : WindowBound i L n q a b V) (w : WindowBound i L n q a b W) :
    WindowBound i L n q a b (V+W) := by
  unfold WindowBound portion at *
  rw [add_integral h j,outer_add,all_add h j]
  linarith only [v,w]

theorem energy_samples (g : Counts.Grid L n row) (large : 1000 ≤ L)
    (c : Close i L n a b) (top : m+1+k < L) (v : Fin (k+1) → ℝ) :
    WindowBound i L n (Counts.q L n row) a b (energy m L v) := by
  let F := fun (e : Bool) (y : ℝ) => (comp m L v e y)^2
  have each (e : Bool) : WindowBound i L n (Counts.q L n row) a b (F e) := by
    obtain ⟨A,_,rep⟩ := component_band top v e
    unfold F
    rw [rep]
    exact scalar g large c _ le_rfl A
  exact (each false).add ((comp_cont top v false).pow 2) ((comp_cont top v true).pow 2) (each true)

lemma pole_order (m : ℕ) : poleOrd (index (m+1)) ≤ m := by
  unfold index
  split_ifs
  · change 0 ≤ m; omega
  · change 10 ≤ m; omega
  · change 66 ≤ m; omega
  · change 190 ≤ m; omega

theorem energy_split (large : 950 ≤ L) (top : m+1+k < L) (v : Fin (k+1) → ℝ) :
    let i := index (m+1)
    let f := energy m L v
    allY L f ≤ (poleCost i:ℝ)*nearY i L f+(centralCost i:ℝ)*portion i L f := by
  intro i
  let F := fun (e : Bool) (y : ℝ) => (comp m L v e y)^2
  have C (e) : Continuous (F e) := (comp_cont top v e).pow 2
  have each (e) : allY L (F e) ≤ (poleCost i:ℝ)*nearY i L (F e) + (centralCost i:ℝ)*portion i L (F e) :=
    actual_native_budget e m k L v large top i (pole_order m)
  change allY L (F false+F true) ≤ (poleCost i:ℝ)*nearY i L (F false+F true)+
    (centralCost i:ℝ)*portion i L (F false+F true)
  have e : portion i L (F false + F true) = portion i L (F false) + portion i L (F true) :=
    add_integral (C false) (C true) L _ _
  rw [all_add (C false) (C true),near_add (C false) (C true),e]
  linarith only [each false,each true]

end
end SphericalDesigns.Construction.Low
