import SphericalDesigns.Projector.Budget

/-! Transpose the truncated convolutions once. All objects are real
here, including the physical sources. Only the test row and the
linear map have been rounded to integer grids. -/
namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 65536

abbrev Field := Bool → ℕ → ℝ
def col (s : Bool) := if s then 17 else 16
def act (T : Bank) (s : Bool) (j k : ℕ) (x : ℕ → ℝ) : ℝ :=
  ∑ p ∈ range 256, (channel T k s (255-j) p:ℝ)*x p
def pulse (T : Bank) (s : Bool) (j : ℕ) : ℝ := (raw (T (some .pulse) s).w j:ℝ)
def applyRow (T : Bank) (S : State) (s : Bool) (j : ℕ) :=
  10^11*S.b s j + pulse T s j*S.h +
    ∑ k ∈ range 18, act T s j k (S.x k)

structure Model (T : Bank) (S : State) (y : Field) : Prop where
  eq : ∀ s j, j < 256 → 10^11*y s j = applyRow T S s j
  neg : ∀ s j, j < 128 → y s j = S.x (col s) (127-j)
  anchor : y false 128 = S.t

variable {q : Row} {g : Goal} {T : Bank} {S : State} {y : Field}

lemma reverseSum (f : ℕ → ℝ) : ∑ j ∈ range 256, f (255-j) = ∑ j ∈ range 256, f j :=
  sum_bij' (fun j _ => 255-j) (fun j _ => 255-j)
    (fun j _ => mem_range.mpr (show 255-j < 256 by omega)) (fun j _ => mem_range.mpr (show 255-j < 256 by omega))
    (fun j l => by change 255-(255-j) = j;have := mem_range.mp l;omega) (fun j l => by change 255-(255-j) = j;have := mem_range.mp l;omega)
    (fun _ _ => rfl)

lemma coaction (T : Bank) (q : Row) (g : Goal) (s : Bool) (k : ℕ) (x : ℕ → ℝ) :
    hdot (influence q g T k s) x = hdot (vec q g s) (fun j => act T s j k x) := by
  rw [hdot,hdot]
  simp only [influence,VerifiedDot.conv,Int.cast_sum,Int.cast_mul,sum_mul,act,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro j hj
  have a := mem_range.mp hj
  rw [show 255-(255-j)=j by omega,←reverseSum (fun p => (vec q g s j:ℝ)*((channel T k s j p:ℝ)*x p))]
  apply sum_congr rfl
  intro p hp
  unfold channel
  have b := mem_range.mp hp
  rw [show 255-(255-p)=p by omega,mul_assoc]

def influenceSum (T : Bank) (q : Row) (g : Goal) (s : Bool) (S : State) :=
  ∑ k ∈ range 18, hdot (influence q g T k s) (S.x k)

theorem Model.action (a : Model T S y) (hq : Safe q) (g : Goal) (s : Bool) :
    10^11*hdot (vec q g s) (y s) =
      10^11*hdot (vec q g s) (S.b s) + (pulseWord q g T s:ℝ)*S.h +
      influenceSum T q g s S := by
  simp only [influenceSum,coaction]
  simp only [hdot,pulse_eq g T hq,Int.cast_sum,Int.cast_mul,
    mul_sum,sum_mul]
  rw [sum_comm (s:=range 18),←sum_add_distrib,←sum_add_distrib]
  apply sum_congr rfl
  intro j _
  have t := a.eq s (255-j) (by omega)
  rw [applyRow,pulse] at t
  rw [←mul_sum]
  linear_combination (vec q g s j:ℝ) * t

lemma change_dot (q : Row) (g : Goal) (T : Bank) (k : ℕ) (x : ℕ → ℝ) :
    hdot (coef q g T k) x =
      hdot (influence q g T k true) x + hdot (influence q g T k false) x +
      10^11*(∑ j ∈ range 256, (change q g k j:ℝ)*x j) := by
  rw [←reverseSum (fun j => (change q g k j:ℝ)*x j)]
  simp only [hdot,coef,Int.cast_add,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,
    add_mul,mul_assoc,mul_sum,sum_add_distrib]

theorem total_eq (T : Bank) (q : Row) (g : Goal) (S : State) :
    total T g q S.x = influenceSum T q g true S + influenceSum T q g false S +
      10^11*(∑ k ∈ range 18, ∑ j ∈ range 256, (change q g k j:ℝ)*S.x k j) := by
  simp only [total,change_dot,sum_add_distrib,←mul_sum,influenceSum]

end
end SphericalDesigns.Construction.Projector
