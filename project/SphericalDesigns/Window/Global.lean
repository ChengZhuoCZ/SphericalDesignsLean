import SphericalDesigns.Window.Gauge
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}

open Forcing (coarse fine envelope)
open Projector (readNum)

lemma Context.prefix_bound (a : Context L n i T W p) (d : ℕ) (hd : d < 21) :
    |discrepancy L n i (d+1)| ≤ 5 := by
  have e := Forcing.stored_prefix a.mass a.grid a.big hd
  have u := a.mass.1.square a.grid
  have t := Forcing.nextParam_bound a.grid a.big
  have m := Forcing.bound_scaled u (readNum W.A d)
  have b := Forcing.bound_scaled t (readNum W.B d)
  have q := Forcing.bound_scaled (by norm_num : |(1:ℝ)| ≤ 1) (readNum (W.source 0).mid d)
  have c : (envelope W 0 d:ℝ) ≤ (coarse 0:ℝ)*10^9 := by
    exact_mod_cast (a.physical.1 ⟨0,by decide⟩ ⟨d,by omega⟩).1
  rw [envelope,if_pos rfl,coarse,if_pos rfl,Int.cast_add,Int.cast_add,Int.cast_add] at c
  norm_num only [Nat.cast_ofNat] at c
  rw [abs_le] at e m b q ⊢
  constructor <;> linarith only [c,e.1,e.2,m.1,m.2,b.1,b.2,q.1,q.2]

theorem Context.discrepancy (a : Context L n i T W p) {d : ℕ} (hd : d < n-1) :
    |Counts.discrepancy L n i (d+1)| ≤ 5 := by
  by_cases q : d < 21
  · exact a.prefix_bound d q
  by_cases s : n-(d+1) ≤ 21
  · let j := n-(d+1)-1
    have t : j < 21 := by unfold j;omega
    have z := Forcing.prefix_eq a.grid true t
    rw [Forcing.disc,if_pos rfl,show n-(j+1)=d+1 by unfold j;omega] at z
    rw [←abs_neg,z]
    exact a.prefix_bound _ t
  exact (rounded (by omega) (by omega)).1.trans (by norm_num)

lemma Context.power (a : Context L n i T W p) (u : Trial v w)
    (h : 1 ≤ k) (t : k ≤ 15) (d : Fin n) :
    |source (X v) (Y v) w d k| ≤ coarse k ∧
      (64 ≤ d.val → d.val+64 < n → |source (X v) (Y v) w d k| ≤ (fine k:ℝ)/10^6) := by
  let s := decide (¬2*d.val < n)
  have q := u.cells d d.isLt
  have e : orientedX n d (X v d) = Arc.localX s (X v d) := by
    simp only [orientedX,Arc.localX,s,decide_eq_true_eq];split_ifs <;> tauto
  rw [e] at q
  have f := Forcing.from_profile a.profiles a.grid a.cell u.cells u.cap d q h t
  let j := min 128 (levelN n d)
  have z : 10^9*|source (X v) (Y v) w d k| ≤ (envelope W k j:ℝ) := by
    have b := abs_add_le
      (10^9*(Forcing.sign s k * source (X v) (Y v) w d k)-readNum (W.source k).mid j)
      (readNum (W.source k).mid j:ℝ)
    rw [sub_add_cancel,abs_mul,abs_of_pos (by norm_num : 0 < (10:ℝ)^9),abs_mul,
      Forcing.sign_abs,one_mul] at b
    rw [envelope,if_neg (by omega),add_zero,add_comm,Int.cast_add,Int.cast_abs]
    exact b.trans (add_le_add f le_rfl)
  have m := a.physical.1 ⟨k,by omega⟩ ⟨j,by unfold j;omega⟩
  dsimp only at m
  constructor
  · have l : (envelope W k j:ℝ) ≤ (coarse k:ℝ)*10^9 := by exact_mod_cast m.1
    linarith only [z,l]
  · intro l b
    have dd : 64 ≤ j := by unfold j levelN;omega
    have r : (envelope W k j:ℝ) ≤ (fine k:ℝ)*1000 := by exact_mod_cast m.2 dd
    linarith only [z,r]

lemma Context.coarse (a : Context L n i T W p) (u : Trial v w)
    (hl : |l| ≤ r) (b : Bounded z r) : Coarse (inputs v w l z) r := by
  have hr := (abs_nonneg _).trans hl
  intro k hk d
  rw [inputs,val]
  split
  · rename_i e
    subst k
    rw [abs_mul]
    exact mul_le_mul hl (a.discrepancy (show d.val < n-1 from d.isLt)) (abs_nonneg _) hr
  · split
    · rename_i ht
      rw [Forcing.coarse,if_neg (by omega),if_pos ht]
      split
      · exact (b.2 _ _).trans (mul_le_mul_of_nonneg_left (by
          push_cast;exact (limit_range ..).2) hr)
      · rw [abs_zero];positivity
    · split
      · rw [abs_mul]
        exact mul_le_mul hl (a.power u (by omega) (by omega) _).1 (abs_nonneg _) hr
      · rw [abs_zero];positivity

end
end SphericalDesigns.Construction.Window
