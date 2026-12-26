import SphericalDesigns.Motion.Sites

/-! Motion coefficients for both physical polygons together, uniformly
in the power. The same energy is used for every term in a column. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar SphericalDesigns.Mask.Tail
open Latitude Latitude.PhysicalMass954
noncomputable section
set_option maxHeartbeats 1600000
variable {L n : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : space L n i}

def weight (d k : ℕ) : ℝ := κ d * cap d ^ k/k.factorial +
  if k = 0 then 0 else (cap d+85/1000)^(k-1)/(2*(k-1).factorial)

lemma weight_succ (d k : ℕ) : weight d (k+1) =
    (((k:ℝ)+2)*cap d^(k+1)*κ d+((k:ℝ)+1)*(k+2)/2*(cap d+85/1000)^k) /
    ((k+2).factorial:ℝ) := by
  simp only [weight,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
  rw [Nat.factorial_succ (k+1),Nat.factorial_succ k]
  push_cast
  have fk : (k.factorial:ℝ) ≠ 0 := by positivity
  field_simp
  ring

lemma ring_bound {N : ℕ} (g : Grid L n i) (B : InCells i n X Y)
    (hw : ‖w‖ ≤ 85/1000) (j : Fin n) (f : Fin N → Group L n i j)
    (zero : ∑ a, w.val (⟨j,f a⟩,true) = 0)
    {x : ℝ} (h : |x| ≤ cap (levelN n j)) (k : ℕ) :
    |motionNumer (k+1) x (fun a => drift X Y w ⟨j,f a⟩)/(k+1).factorial| ≤
      weight (levelN n j) k * ∑ a, power w ⟨j,f a⟩ := by
  let u := fun a => drift X Y w ⟨j,f a⟩
  let d := levelN n j
  let E := ∑ a, power w ⟨j,f a⟩
  have s : |∑ a, u a| ≤ κ d*E := by
    have eq : ∑ a, (u a - w.val (⟨j,f a⟩,true)) = ∑ a, u a := by rw [sum_sub_distrib,zero,sub_zero]
    rw [←eq,show E = ∑ a, power w ⟨j,f a⟩ from rfl,mul_sum]
    exact (abs_sum_le_sum_abs ..).trans (sum_le_sum (fun a _ => (drift_bound g B hw _).1))
  cases k with
  | zero =>
    simpa only [motionNumer,zero_add,pow_one,add_sub_cancel_left,Nat.factorial_one,
      Nat.cast_one,div_one,weight,pow_zero,mul_one,Nat.factorial_zero,ite_true,if_pos rfl,add_zero] using s
  | succ k =>
    have tp := (cap_range d).1
    have p : ∑ a, (u a)^2 ≤ E :=
      sum_le_sum (fun a _ => (drift_bound g B hw _).2.1)
    have ed (a : Fin N) : |x+u a| ≤ cap d + 85/1000 :=
      (abs_add_le ..).trans (add_le_add h (drift_bound g B hw _).2.2)
    have sig := Joint.local_scaled_motion k u tp (by linarith : 0 < cap d+85/1000)
       h ed (by norm_num) p s
    have den : 0 < ((k+2).factorial:ℝ) := by positivity
    rw [abs_div,abs_of_pos den,weight_succ]
    simpa only [div_mul_eq_mul_div] using div_le_div_of_nonneg_right sig den.le

def groupEnergy (w : space L n i) (j : Fin n) : ℝ := ∑ a : Group L n i j, power w ⟨j,a⟩

lemma group_nonneg (w : space L n i) (j : Fin n) : 0 ≤ groupEnergy w j :=
  sum_nonneg fun _ _ => add_nonneg (sq_nonneg _) (sq_nonneg _)

lemma group_total (w : space L n i) : ∑ j, groupEnergy w j = ‖w‖^2 := by
  rw [←energy,Fintype.sum_sigma];rfl

lemma group_limit (hw : ‖w‖ ≤ 85/1000) (j : Fin n) :
    groupEnergy w j ≤ (85/1000)^2 := by
  refine (single_le_sum (f:=groupEnergy w) (fun j _ => group_nonneg w j) (mem_univ j)).trans ?_
  rw [group_total]
  exact pow_le_pow_left₀ (norm_nonneg _) hw 2

def variation (X Y : ℕ → ℝ) (w : space L n i) (j : Fin n) (b : ℕ) : ℝ :=
  (∑ a : Group L n i j,
    let x := offset L n i X Y (first a) j
    ((x+drift X Y w ⟨j,a⟩)^b-x^b)) / b.factorial

theorem variation_bound (g : Grid L n i) (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000)
    (j : Fin n) (k : ℕ) :
    |variation X Y w j (k+1)| ≤ weight (levelN n j) k * groupEnergy w j := by
  rw [variation,groupEnergy,Fintype.sum_sum_type,Fintype.sum_sum_type,add_div,mul_add]
  exact (abs_add_le ..).trans (add_le_add
    (ring_bound g B hw j Sum.inl (w.property j).1 (offset_bound g B j.isLt true) k)
    (ring_bound g B hw j Sum.inr (w.property j).2 (offset_bound g B j.isLt false) k))

theorem variation_tail (g : Grid L n i) (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000)
    (j : Fin n) {b : ℕ} (hb : 2 ≤ b) :
    |variation X Y w j b| ≤
      (16/100:ℝ)^2*((b:ℝ)^2*(106/100:ℝ)^b)/b.factorial := by
  obtain ⟨k,rfl⟩ : ∃ k, b = k+2 := ⟨b-2,by omega⟩
  have p := group_limit hw j
  have t := cap_range (levelN n j)
  have q := profile (levelN n j)
  have a := pow_le_one₀ t.1 (by linarith only [t.2]) (n:=k+1)
  have b := pow_le_one₀ (by linarith only [t.1] : 0 ≤ cap (levelN n j)+85/1000)
    (by linarith only [t.2]) (n:=k)
  have h : ((k:ℝ)+2)*cap (levelN n j)^(k+1)*κ (levelN n j) +
      ((k:ℝ)+1)*(k+2)/2*(cap (levelN n j)+85/1000)^k ≤
      ((k:ℝ)+2)^2*(106/100:ℝ)^(k+2) := by
    have kc := q.2.2.1
    have z := mul_le_mul a q.2.2.2.1 kc.le zero_le_one
    nlinarith only [mul_le_mul_of_nonneg_left z (show (0:ℝ) ≤ k+2 by positivity),
      mul_le_mul_of_nonneg_left b (show (0:ℝ) ≤ (k+1)*(k+2)/2 by positivity),
      Nat.cast_nonneg (α:=ℝ) k,sq_nonneg (k:ℝ),
      mul_le_mul_of_nonneg_left (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 106/100) (n:=k+2)) (sq_nonneg ((k:ℝ)+2))]
  apply (variation_bound g B hw j (k+1)).trans
  rw [weight_succ,div_mul_eq_mul_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  push_cast
  rw [mul_comm ((16/100:ℝ)^2)]
  exact mul_le_mul h (p.trans (by norm_num)) (group_nonneg ..) (by positivity)

end
end SphericalDesigns.Construction.Motion

