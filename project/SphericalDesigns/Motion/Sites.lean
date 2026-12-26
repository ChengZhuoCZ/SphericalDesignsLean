import SphericalDesigns.Motion.Drift

/-! Uniform clearance and coordinatewise drift for the actual sites. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Latitude.PhysicalMass954
open Transition.Geom (Raw)
noncomputable section
set_option maxHeartbeats 1600000
variable {L n j : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : space L n i}

def cap (d : ℕ) : ℝ := Raw.threshold d
lemma cap_range (d : ℕ) : 0 ≤ cap d ∧ cap d ≤ 9/10 := by
  refine ⟨?_,threshold_le _⟩
  unfold cap Raw.threshold
  split_ifs <;> norm_num

lemma spare (d : ℕ) :
    radius d + 85/1000 + cap d ≤ 5929/1000*((d:ℝ)+3/4) := by
  unfold radius cap Raw.threshold
  split_ifs <;> push_cast <;> try (subst d;norm_num)
  all_goals
    have z : (3:ℝ) ≤ d := by exact_mod_cast (show 3 ≤ d by omega)
    linarith

def offset (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (b : Bool) (j : ℕ) :=
  (if b then plusOffset else minusOffset) (levelN n j) (mass L n i j) (X j) (Y j)

lemma offset_bound (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (b : Bool) :
    |offset L n i X Y b j| ≤ cap (levelN n j) := by
  let d := levelN n j
  by_cases le : 4 ≤ d
  · have eq : cap d = 9/10 := by
      unfold cap Raw.threshold
      split_ifs <;> first | omega | norm_num
    rw [eq]
    cases b
    · exact (g.offsets B jn).2
    · exact (g.offsets B jn).1
  let m := mass L n i j
  have even : ¬uneven d m := fun e => by have : d = 40 := (g.uneven_location jn e).2;omega
  have eq : (clipped n j).val = d := by change min 125 d = _;omega
  have h := (g.centered_bounds B jn).1
  rw [eq] at h
  have s : 0 ≤ halfSpace d m (X j) (Y j) := Real.sqrt_nonneg _
  change |(if b then plusOffset else minusOffset) d m (X j) (Y j)| ≤ _
  cases b <;> simp only [Bool.false_eq_true,if_false,if_true,plusOffset,minusOffset,if_neg even] <;>
    apply (abs_add_le ..).trans
  · rw [abs_neg,abs_of_nonneg s]; exact h
  · rw [abs_of_nonneg s]; exact h

lemma clearance (g : Grid L n i) (B : InCells i n X Y) (a : Vertex L n i) :
    let r := radius (levelN n a.1)+85/1000
    r ≤ L*angle X Y a ∧ r ≤ L*(π-angle X Y a) := by
  intro r
  let j := a.1.val
  let d := levelN n j
  let m := mesh L (2*n+1)
  have hn : j < n := a.1.isLt
  have u : (d:ℝ) ≤ j := by exact_mod_cast min_le_left j (n-1-j)
  have v : (d:ℝ)+j+1 ≤ n := by exact_mod_cast (show d+j+1 ≤ n by unfold d levelN;omega)
  have ep : ((n:ℝ)+1/2)*m = π*L := by
    unfold m mesh Tperiod
    push_cast
    field_simp
  have h : r + cap d ≤ m*((d:ℝ)+3/4) :=
    (spare d).trans (mul_le_mul_of_nonneg_right g.spacing.1 (by positivity))
  have s := abs_le.mp (offset_bound g B hn (first a.2))
  have eq : (L:ℝ)*angle X Y a = m*((j:ℝ)+3/4) + offset L n i X Y (first a.2) j := by
    rw [angle,mul_div_cancel₀ _ g.positive.ne',ordinate,center_eq];rfl
  have mp : 0 < m := g.mesh_product.1
  rw [mul_sub,eq]
  change -cap d ≤ _ ∧ _ ≤ cap d at s
  constructor
  · linarith only [h,s.1,mul_le_mul_of_nonneg_left u mp.le]
  · linarith only [h,s.2,ep,mul_le_mul_of_nonneg_left v mp.le]

def drift (X Y : ℕ → ℝ) (w : space L n i) (a : Vertex L n i) :=
  L*(latitudeAfter L (angle X Y a) (w.val (a,true)) (w.val (a,false)) - angle X Y a)

lemma drift_bound (g : Grid L n i) (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000)
    (a : Vertex L n i) :
    |drift X Y w a - w.val (a,true)| ≤ κ (levelN n a.1)*power w a ∧
    (drift X Y w a)^2 ≤ power w a ∧ |drift X Y w a| ≤ 85/1000 := by
  have pt : √(power w a) ≤ 85/1000 :=
    (Real.sqrt_le_sqrt (one_le w a)).trans (by rw [Real.sqrt_sq (norm_nonneg _)];exact hw)
  obtain ⟨l,r⟩ := clearance g B a
  obtain ⟨q,z⟩ := after_error _ (by exact_mod_cast g.large : (950:ℝ) ≤ L)
    (u:=w.val (a,true)) (v:=w.val (a,false)) pt l r
  refine ⟨q,?_,z.trans pt⟩
  have sq := pow_le_pow_left₀ (abs_nonneg _) z 2
  rw [sq_abs,Real.sq_sqrt (by positivity)] at sq
  exact sq

end
end SphericalDesigns.Construction.Motion

