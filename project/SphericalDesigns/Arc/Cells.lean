import SphericalDesigns.Arc.Source
import SphericalDesigns.Arc.Coordinates

/-! Uniform cells use the nearest pole for orientation. Switching to a
specific pole does not change the admissible set on symmetric cells. -/
namespace SphericalDesigns.Construction.Arc
open SphericalDesigns.Mask.Tail
open Transition.Geom (Raw)
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 8192

def sourceBox (i : Fin 26) (d : ℕ) := Source.atLevel i.val (min 128 d)
def UniformCells (i : Fin 26) (n : ℕ) (X Y : ℕ → ℝ) :=
  ∀ j < n, (sourceBox i (levelN n j)).represented (Counts.orientedX n j (X j)) (Y j)
def localX (south : Bool) (x : ℝ) := if south then -x else x

variable {i : Fin 26} {d j n L : ℕ} {X Y : ℕ → ℝ} {x y : ℝ}

lemma broader {b t : Raw} (w : Source.wider b t) (h : b.represented x y) :
    t.represented x y := by
  obtain ⟨l,_,r,u,_,v⟩ := w
  exact ⟨le_trans (by exact_mod_cast l) h.1,h.2.1.trans (by exact_mod_cast r),
    le_trans (by exact_mod_cast u) h.2.2.1,h.2.2.2.trans (by exact_mod_cast v)⟩

lemma clipped_wider (hi : i.val < 25) (n j : ℕ) :
    Source.wider (sourceBox i (levelN n j)) (Counts.cell i n j) := by
  have t := (Source.containment i hi ⟨min 128 (levelN n j), by omega⟩).1
  have e : (⟨min 125 (min 128 (levelN n j)),by omega⟩ : Fin 126) = Counts.clipped n j := by
    apply Fin.ext
    simp only [Counts.clipped]
    omega
  dsimp only at t
  rw [e] at t
  exact t

theorem UniformCells.inCells (h : UniformCells i n X Y) (hi : i.val < 25) :
    Counts.InCells i n X Y :=
  fun j hj => broader (clipped_wider hi n j) (h j hj)

theorem uniform_nonempty (hi : i.val < 25) (n : ℕ) : ∃ X Y, UniformCells i n X Y := by
  let a := fun j => sourceBox i (levelN n j)
  refine ⟨fun j => Counts.orientedX n j (((a j).xl:ℝ)/10^6),fun j => ((a j).yl:ℝ)/10^6,?_⟩
  intro j _
  rw [Counts.orient_twice]
  have w := clipped_wider hi n j
  have x : ((a j).xl:ℝ) ≤ (a j).xu := by exact_mod_cast w.2.1
  have y : ((a j).yl:ℝ) ≤ (a j).yu := by exact_mod_cast w.2.2.2.2.1
  change ((a j).xl:ℝ) ≤ _ ∧ _ ≤ ((a j).xu:ℝ) ∧ ((a j).yl:ℝ) ≤ _ ∧ _ ≤ ((a j).yu:ℝ)
  refine ⟨?_,?_,?_,?_⟩ <;> linarith only [x,y]

lemma symm_x (hi : i.val < 25) (hd : 21 ≤ d) (h : (sourceBox i d).represented x y) :
    (sourceBox i d).represented (-x) y := by
  have t : (sourceBox i d).xl = -(sourceBox i d).xu :=
    ((Source.containment i hi ⟨min 128 d,by omega⟩).2 (by dsimp;omega)).1
  obtain ⟨l,u,v⟩ := h
  refine ⟨?_,?_,v⟩
  · rw [t,Int.cast_neg];linarith only [u]
  · rw [t,Int.cast_neg] at l;linarith only [l]

lemma source_eq (i : Fin 26) (hn : 528 ≤ n) (hd : d < 304) (south : Bool) :
    sourceBox i (levelN n (site n south d)) = sourceBox i d := by
  rw [site_level (by omega),levelN,sourceBox,sourceBox,
    show min 128 (min d (n-1-d)) = min 128 d by omega]

theorem UniformCells.local_box (h : UniformCells i n X Y) (hi : i.val < 25)
    (hn : 528 ≤ n) (hd : d < 304) (south : Bool) :
    let j := site n south d
    (sourceBox i d).represented (localX south (X j)) (Y j) := by
  intro j
  have h0 := h _ (site_lt (by omega : d < n) south)
  rw [source_eq _ hn hd] at h0
  change (sourceBox i d).represented (Counts.orientedX n j (X j)) (Y j) at h0
  by_cases l : 21 ≤ d
  · have q := symm_x hi l h0
    unfold Counts.orientedX at h0 q
    unfold localX
    split_ifs at h0 q ⊢ <;> first | assumption | simpa only [neg_neg] using q
  · have eq : Counts.orientedX n j (X j) = localX south (X j) := by
      cases south <;> simp only [j,site,localX,Counts.orientedX,Bool.false_eq_true,if_true,if_false]
      · rw [if_pos (by omega)]
      · rw [if_neg (by omega)]
    rw [eq] at h0
    exact h0

end
end SphericalDesigns.Construction.Arc

