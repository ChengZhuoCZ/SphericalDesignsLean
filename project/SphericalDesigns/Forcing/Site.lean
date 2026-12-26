import SphericalDesigns.Projector.Test
import SphericalDesigns.Bridge.Output

/-! Source cells for the two signed input coordinates at any level.
The exact mass is used in the first 21 levels. Elsewhere centering
at zero permits division by the certified lower mass. -/
namespace SphericalDesigns.Construction.Forcing
open Real SphereCert.Support BoxFFT Counts Arc Transition.Geom Transition.Geom.Tables
open SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 65536

def refMass (i : Fin 26) (d : ℕ) := mass0 i ⟨min 125 d,by omega⟩
def argX (u : Raw) : ZBox := ⟨u.xl*10^14,u.xu*10^14⟩
def argY (u : Raw) : ZBox := ⟨u.yl*10^14,u.yu*10^14⟩
def first (i : Fin 26) (d : ℕ) := divPos (argX (sourceBox i d)) (refMass i d)
def second (i : Fin 26) (d : ℕ) :=
  if d=0 then divPos (subB (mulOut B (first i d) (first i d)) (rq (1/4))) 2
  else divPos (argY (sourceBox i d)) (refMass i d)
def secondScaled (i : Fin 26) (d : ℕ) :=
  if d=0 then intMulB (second i d) (refMass i d) else argY (sourceBox i d)

variable {i : Fin 26} {x y : ℝ} {d m : ℕ} {W : ZBox}

lemma scaled (h : (sourceBox i d).represented x y) :
    (argX (sourceBox i d)).Holds B x ∧ (argY (sourceBox i d)).Holds B y := by
  obtain ⟨l,u,s,t⟩ := h
  norm_num [argX,argY,ZBox.Holds,B,precision]
  constructor <;> constructor <;> linarith

lemma divide {b : ℤ} (hp : 0 < b) (a : (b:ℝ) ≤ m)
    (w : W.Holds B x) (v : (m:ℝ) = b ∨ W.lo = -W.hi) :
    (divPos W b).Holds B (x/m) := by
  have u := divPos_sound hp w
  rcases v with e|e
  · rw [e];exact u
  have eq : x/m = x/m*b/b := (mul_div_cancel_right₀ _ (show (b:ℝ) ≠ 0 from (Int.cast_pos.mpr hp).ne')).symm
  rw [eq]
  refine divPos_sound hp ?_
  all_goals
    have pb : 0 < (b:ℝ) := by exact_mod_cast hp
    have pm := pb.trans_le a
    have tr : x/m*b = x*((b:ℝ)/m) := by ring
    have u : |(B:ℝ)*x| ≤ (W.hi:ℝ) := by
      rw [abs_le,←Int.cast_neg,←e]
      exact w
    have z : |(B:ℝ)*(x/m*b)| ≤ (W.hi:ℝ) := by
      rw [tr,←mul_assoc,abs_mul,abs_of_pos (div_pos pb pm)]
      exact (mul_le_of_le_one_right (abs_nonneg _) ((div_le_one pm).mpr a)).trans u
    have q := abs_le.mp z
    rw [←Int.cast_neg,←e] at q
    exact q

structure Local (i : Fin 26) (d m : ℕ) (x y : ℝ) : Prop where
  range : (sourceBox i d).represented x y
  lower : (refMass i d:ℝ) ≤ m
  exactMass : d < 21 → (m:ℝ) = refMass i d
  first25 : i.val < 25

lemma positivity_ref (i : Fin 26) (d : ℕ) : 0 < refMass i d :=
  (all_grid i ⟨min 125 d,by omega⟩).1

lemma Local.pos (h : Local i d m x y) : 0 < (m:ℝ) :=
  (Int.cast_pos.mpr (positivity_ref i d)).trans_le h.lower

lemma Local.cells (h : Local i d m x y) :
    (first i d).Holds B (z m x) ∧ (second i d).Holds B (varianceInput d m x y) ∧
    (argX (sourceBox i d)).Holds B ((m:ℝ)*z m x) ∧
    (secondScaled i d).Holds B ((m:ℝ)*varianceInput d m x y) := by
  obtain ⟨sx,sy⟩ := scaled h.range
  have zc := (Source.containment i h.first25 ⟨min 128 d,by omega⟩).2
  have f : (first i d).Holds B (z m x) := by
    refine divide (positivity_ref i d) h.lower sx ?_
    by_cases hd : d < 21
    · exact Or.inl (h.exactMass hd)
    · have e : (sourceBox i d).xl = -(sourceBox i d).xu := (zc (by dsimp;omega)).1
      right; simp only [argX,e,neg_mul]
  have s : (second i d).Holds B (varianceInput d m x y) := by
    rw [second,varianceInput]
    split
    · have a := divPos_sound (by decide : 0 < (2:ℤ))
        (sub_ok (mulOut_sound bpos f f) (rq_sound (1/4)))
      simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat,Int.cast_ofNat,sq] using a
    · refine divide (positivity_ref i d) h.lower sy ?_
      by_cases hd : d < 21
      · exact Or.inl (h.exactMass hd)
      · have e : (sourceBox i d).yl = -(sourceBox i d).yu := (zc (by dsimp;omega)).2
        right; simp only [argY,e,neg_mul]
  refine ⟨f,s,?_,?_⟩
  · rw [z,mul_div_cancel₀ _ h.pos.ne']
    exact sx
  · rw [secondScaled]
    split
    · have u := intMulB_sound (refMass i d) s
      rw [←h.exactMass (by omega),mul_comm] at u
      exact u
    · rw [varianceInput,if_neg (by assumption),mul_div_cancel₀ _ h.pos.ne']
      exact sy

end
end SphericalDesigns.Construction.Forcing
