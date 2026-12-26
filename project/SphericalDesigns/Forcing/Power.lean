import SphericalDesigns.Forcing.Profile
namespace SphericalDesigns.Construction.Forcing
open Real SphereCert.Support BoxFFT Counts Arc Bridge Projector
open SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536

def sign (s : Bool) (k : ℕ) := if s then (-1:ℝ)^k else 1

lemma sign_abs (s : Bool) (k : ℕ) : |sign s k| = 1 := by
  cases s <;> simp [sign,abs_pow]

lemma local_var (s : Bool) (d m : ℕ) (x y : ℝ) :
    varianceInput (min 128 d) m (localX s x) y = varianceInput d m x y := by
  have a (u : ℝ) : varianceInput (min 128 d) m u y = varianceInput d m u y := by
    simp only [varianceInput, show min 128 d = 0 ↔ d = 0 by omega]
  rw [a]
  cases s
  · rfl
  · exact var_flip ..

lemma local_half (s : Bool) (d m : ℕ) (x y : ℝ) :
    halfSpace (min 128 d) m (localX s x) y = halfSpace d m x y := by
  rw [halfSpace,halfSpace,local_var]
  cases s <;> simp [localX,z,neg_div]

lemma local_poly (s : Bool) (d m : ℕ) (x y : ℝ) (k : ℕ) :
    ordinary (min 128 d) m (localX s x) y k = sign s k * ordinary d m x y k := by
  have e : ordinary (min 128 d) m (localX s x) y k = ordinary d m (localX s x) y k := by
    simp only [Bridge.ordinary,halfSpace,varianceInput,show min 128 d=0 ↔ d=0 by omega]
  rw [e]; cases s
  · simp [sign,localX]
  · exact ordinary_flip ..

lemma clipped_rate (d k : ℕ) : rate (min 128 d) k = rate d k := by
  by_cases h : d ≤ 128
  · rw [min_eq_right h]
  rw [min_eq_left (by omega)]
  unfold rate Transition.Geom.Raw.threshold
  simp only [if_neg (by omega : d ≠ 0),if_neg (by omega : d ≠ 1),if_neg (by omega : d ≠ 2),
    if_neg (by omega : d ≠ 3)]
  rfl

variable {L n j k : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : Motion.space L n i} {s : Bool}

lemma at_cell (g : Grid L n i) (hi : i.val < 25) (jn : j < n)
    (b : (sourceBox i (levelN n j)).represented (localX s (X j)) (Y j)) :
    Local i (min 128 (levelN n j)) (mass L n i j) (localX s (X j)) (Y j) := by
  have m : refMass i (min 128 (levelN n j)) = Transition.Geom.mass0 i (clipped n j) := by
    unfold refMass clipped
    congr 1;ext;dsimp;omega
  refine ⟨by simpa only [sourceBox,←min_assoc,min_self] using b,?_,?_,hi⟩
  · rw [m];exact (g.min_mass jn).1
  · intro h
    rw [m];exact (g.min_mass jn).2 (by simp only [clipped];omega)

lemma endpoint (g : Grid L n i) (hi : i.val < 25) (u : UniformCells i n X Y)
    (jn : j < n) (e : levelN n j = 0) {W : Projector.Limits} (v : Profile i W) :
    |10^9*actualY L n i X Y j - W.target| ≤ (W.span:ℝ) := by
  let t := decide (¬2*j<n)
  have h : orientedX n j (X j) = localX t (X j) := by
    simp only [orientedX,localX,t,decide_eq_true_eq];split_ifs <;> tauto
  have p := u j jn
  rw [h] at p
  have r := (at_cell g hi jn p).cells.2.2.2
  rw [local_var,e,min_eq_right (by omega : 0 ≤ 128)] at r
  rw [actualY,targetY,e]
  exact contained.width v.1 r

lemma poly_cell (g : Grid L n i) (hi : i.val < 25) (u : UniformCells i n X Y)
    (jn : j < n) (b : (sourceBox i (levelN n j)).represented (localX s (X j)) (Y j))
    (l : 3 ≤ k) (h : k ≤ 15) :
    (nominal i (min 128 (levelN n j)) k).Holds B
      (sign s k * ordinary (levelN n j) (mass L n i j) (X j) (Y j) k) := by
  rw [nominal,if_neg (by omega),←local_poly]
  apply (at_cell g hi jn b).poly_ok l h
  rw [local_half,local_var,(g.centered_bounds (u.inCells hi) jn).2]
  cases s <;> simp [localX,z,neg_div]

end
end SphericalDesigns.Construction.Forcing
