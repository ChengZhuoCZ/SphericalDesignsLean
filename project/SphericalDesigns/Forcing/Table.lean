import SphericalDesigns.Forcing.Pitch
import SphericalDesigns.Projector.Action
namespace SphericalDesigns.Construction.Forcing
open Real Finset Counts Projector Transition.Geom SphericalDesigns.Mask.Tail
open SphericalDesigns.Wind SphericalDesigns.Mask.Coefficients
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 65536

def checkPrefix (i : Fin 26) (p : ℕ) (W : Limits) (d : ℕ) :=
  |10^9*cen i p d-readNum (W.source 0).mid d| +
    |10^9*da d-readNum W.A d| + |10^9*db d-readNum W.B d| +
      10^9*cum e (d+1) ≤ readNum (W.source 0).rad d
instance (i : Fin 26) (p : ℕ) (W : Limits) (d : ℕ) : Decidable (checkPrefix i p W d) :=
  by unfold checkPrefix;infer_instance

def Stored (i : Fin 26) (p : ℕ) (W : Limits) :=
  Pitch i p ∧ (∀ d : Fin 21, checkPrefix i p W d.val) ∧
  (∀ d : Fin 235, readNum (W.source 0).mid (d.val+21) = 0 ∧
    readNum (W.source 0).rad (d.val+21) = 10^9 ∧ readNum W.A (d.val+21) = 0 ∧
      readNum W.B (d.val+21) = 0) ∧
  ∀ s : Bool, ∀ d : Fin 256, readNum (W.source (col s)).mid d.val = 0 ∧
    readNum (W.source (col s)).rad d.val = tol s d.val
instance prefixDecidable (i : Fin 26) (p : ℕ) (W : Limits) : Decidable (Stored i p W) :=
  by unfold Stored;infer_instance

variable {L n p d : ℕ} {i : Fin 26} {W : Limits}

lemma combined {m a b x u v E : ℝ} {c h j s : ℤ}
    (hr : |x-(m+u*a+v*b)| ≤ E)
    (ha : |u| ≤ 1) (hb : |v| ≤ 1)
    (z : |10^9*m-c| + |10^9*a-h| + |10^9*b-j| + 10^9*E ≤ (s:ℝ)) :
    |10^9*x - (u*h+v*j)-c| ≤ (s:ℝ) := by
  have f (l k : ℝ) (o : |l| ≤ 1) : |l*k| ≤ |k| := by
    rw [abs_mul];exact mul_le_of_le_one_left (abs_nonneg _) o
  have t := abs_le.mp (f u (10^9*a-h) ha)
  have w := abs_le.mp (f v (10^9*b-j) hb)
  have q := abs_le.mp (le_refl |10^9*m-c|)
  rw [abs_le] at hr ⊢
  constructor <;> linarith only [hr.1,hr.2,t.1,t.2,w.1,w.2,q.1,q.2,z]

lemma stored_prefix (h : Stored i p W) (g : Grid L n i) (big : 1000 ≤ L) (hd : d < 21) :
    |10^9*discrepancy L n i (d+1) - (firstParam L n p * readNum W.A d +
      nextParam L n * readNum W.B d) - readNum (W.source 0).mid d| ≤
        (readNum (W.source 0).rad d:ℝ) := by
  apply combined (affine g big hd p) (h.1.square g) (nextParam_bound g big)
  have t := Rat.cast_le (K:=ℝ) |>.mpr (show checkPrefix i p W d from h.2.1 ⟨d,hd⟩)
  push_cast at t
  exact t

lemma stored_center (h : Stored i p W) (hd : 21 ≤ d) (hu : d < 256)
    {x : ℝ} (hx : |x| ≤ 1) (a b : ℝ) :
    |10^9*x - (a * readNum W.A d + b * readNum W.B d) - readNum (W.source 0).mid d| ≤
        (readNum (W.source 0).rad d:ℝ) := by
  have t := h.2.2.1 ⟨d-21,by omega⟩
  dsimp only at t
  rw [Nat.sub_add_cancel hd] at t
  rw [t.1,t.2.1,t.2.2.1,t.2.2.2]
  norm_num [abs_mul]
  linarith only [hx]

def disc (L n : ℕ) (i : Fin 26) (b : Bool) (d : ℕ) :=
  if b then -discrepancy L n i (n-(d+1)) else discrepancy L n i (d+1)

lemma prefix_eq (g : Grid L n i) (b : Bool) (h : d < 21) :
    disc L n i b d = discrepancy L n i (d+1) := by
  cases b
  · rfl
  have hn := g.length
  have hl := g.large
  rw [disc,if_pos rfl,discrepancy,discrepancy,count,if_neg (by omega),
    if_pos (by omega),Nat.sub_sub_self (by omega),count,if_pos (by omega),
    prefix_complement (by omega) (by omega) (by omega)]
  push_cast
  ring

lemma prefix_round (h : 21 ≤ d) (hu : d+23 ≤ n) (b : Bool) :
    |disc L n i b d| ≤ 1 := by
  cases b
  · exact (rounded (j:=d+1) (by omega) (by omega)).1
  rw [disc,if_pos rfl,abs_neg]
  exact (rounded (by omega) (by omega)).1

theorem prefix_band (h : Stored i p W) (g : Grid L n i) (big : 1000 ≤ L)
    (b : Bool) (hd : d < 256) :
    |10^9*disc L n i b d - (firstParam L n p * readNum W.A d +
      nextParam L n * readNum W.B d) - readNum (W.source 0).mid d| ≤
        (readNum (W.source 0).rad d:ℝ) := by
  by_cases a : d < 21
  · rw [prefix_eq g b a]; exact stored_prefix h g big a
  have hn := g.length
  exact stored_center h (by omega) hd (prefix_round (by omega) (by omega) b) _ _

end
end SphericalDesigns.Construction.Forcing
