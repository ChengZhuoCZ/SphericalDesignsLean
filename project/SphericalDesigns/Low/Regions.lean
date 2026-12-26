import SphericalDesigns.Low.Integration
import SphericalDesigns.WindTail.RingWindowWeight

/-! Uniform treatment of the two pairs of polar and central regions.
The common upper bound 5.941 on the mesh is used before any rounding. -/
namespace SphericalDesigns.Construction.Low
open Real Set Transition SphericalDesigns.Mask.Tail Window SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 800000

def start (i : Fin 4) : ℕ := if i.val < 3 then 110 else 214
def endAt (i : Fin 4) : ℕ := if i.val < 3 then 244 else 304
def border (i : Fin 4) : ℝ := if i.val < 3 then 1205 else 1505
def clearance (i : Fin 4) : ℝ := if i.val < 3 then 550 else 230
def keptAt (i : Fin 4) (n j : ℕ) : Prop := j < n ∧ start i ≤ levelN n j
instance (i : Fin 4) (n j : ℕ) : Decidable (keptAt i n j) := inferInstanceAs (Decidable (_∧_))
def skip (i : Fin 4) (n j : ℕ) : Set ℤ := {k | k ≠ 0 ∨ n ≤ j ∨ levelN n j < start i}

lemma border_nonneg (i : Fin 4) : 0 ≤ border i := by unfold border; split <;> norm_num
lemma start_min (i : Fin 4) : 110 ≤ start i := by unfold start; split <;> decide
lemma keep45 {i : Fin 4} {n j : ℕ} (k : keptAt i n j) : actualRing n j :=
  ⟨k.1, by have := start_min i; have := k.2; omega⟩

lemma border_fit (i : Fin 4) : border i + 130 ≤ (τ (g1 i) : ℝ) / (inflation : ℝ) := by
  fin_cases i <;> norm_num [border,g1,inflation,show τ 0 = 1340 by rfl,show τ 2 = 1640 by rfl]

lemma loss_pos (i : Fin 4) : 0 ≤ (loss i : ℝ) := by
  fin_cases i <;> norm_num [loss]

lemma cost (i : Fin 4) : border i * upperTail π 0 (clearance i) + upperTail π 1 (clearance i) <
    (loss i : ℝ) := by
  unfold loss border clearance
  split
  · push_cast; linarith only [losses.1]
  · push_cast; exact losses.2.1

variable {L n j : ℕ} {i : Fin 4}

lemma distant (l : 0 < (L:ℝ)) (jm : j < 2*n+1) (hl : 2 ≤ mesh L (2*n+1))
    (hu : mesh L (2*n+1) ≤ 5941/1000) {e : ℝ} (he : |e| ≤ 1/2) {k : ℤ}
    (remove : k ∈ skip i n j) :
    centerAt L (2*n+1) j + e + 2*π*L*k + clearance i ≤ border i ∨
    π*L - border i + clearance i ≤ centerAt L (2*n+1) j + e + 2*π*L*k := by
  let h := mesh L (2*n+1)
  let c := centerAt L (2*n+1) j
  let P := π*L
  have hp : 0 ≤ h := by dsimp [h]; linarith only [hl]
  have Pp : 0 ≤ P := mul_nonneg pi_pos.le l.le
  have mid : (n+1/2:ℝ)*h = P := by dsimp [h,mesh,Tperiod,P]; push_cast; field_simp
  have ce : c = ((j:ℝ)+3/4)*h := by dsimp [c,centerAt,h]; ring
  have ee := abs_le.mp he
  have jl : (j:ℝ) ≤ 2*(n:ℝ) := by exact_mod_cast (show j ≤ 2*n by omega)
  have e1 : 0 ≤ c+e := by rw [ce]; nlinarith only [ee.1,hl,mul_nonneg (Nat.cast_nonneg j) hp]
  have e2 : c+e ≤ 2*P := by rw [←mid,ce]; nlinarith only [ee.2,hl,mul_le_mul_of_nonneg_right jl hp]
  have cb : clearance i ≤ border i := by unfold clearance border; split <;> norm_num
  have cap : ((start i:ℝ)-1/4)*h + 1/2 + clearance i ≤ border i := by
    unfold start clearance border
    change h ≤ 5941/1000 at hu
    split <;> push_cast <;> linarith only [hu]
  rw [mul_assoc (2:ℝ) π (L:ℝ)]
  change c+e+2*P*k+clearance i ≤ border i ∨ P-border i+clearance i ≤ c+e+2*P*k
  rcases lt_trichotomy k 0 with km|kz|kp
  · left
    have u : (k:ℝ) ≤ -1 := by exact_mod_cast (show k ≤ -1 by omega)
    linarith only [cb,e2,mul_le_mul_of_nonneg_left u (show 0 ≤ 2*P by positivity)]
  · subst k
    norm_num only [Int.cast_zero,mul_zero,add_zero]
    rcases remove with bad|other
    · exact (bad rfl).elim
    by_cases jj : j < n
    · have small : min j (n-1-j) < start i := other.resolve_left (by omega)
      rcases min_lt_iff.mp small with d|d
      · left
        rw [ce]
        have v : (j:ℝ)+1 ≤ start i := by exact_mod_cast d
        linarith only [ee.2,cap,mul_le_mul_of_nonneg_right v hp]
      · right
        rw [←mid,ce]
        have v : (n:ℝ) ≤ j+(start i:ℝ) := by exact_mod_cast (show n ≤ j+start i by omega)
        linarith only [ee.1,cap,mul_le_mul_of_nonneg_right v hp]
    · right
      rw [←mid,ce]
      have hnj : (n:ℝ) ≤ j := by exact_mod_cast le_of_not_gt jj
      linarith only [cb,ee.1,hl,mul_le_mul_of_nonneg_right hnj hp]
  · right
    have u : 1 ≤ (k:ℝ) := by exact_mod_cast (show 1 ≤ k by omega)
    linarith only [cb,e1,Pp,mul_le_mul_of_nonneg_left u (show 0 ≤ 2*P by positivity)]

theorem omitted_cost (l : 950 ≤ (L:ℝ)) (jm : j < 2*n+1) (hl : 2 ≤ mesh L (2*n+1))
    (hu : mesh L (2*n+1) ≤ 5941/1000) (wide : border i ≤ π*L-border i)
    {e : ℝ} (he : |e| ≤ 1/2) :
    let f := fun k : skip i n j => weightedWindow L (border i)
      (centerAt L (2*n+1) j + e + 2*π*L*(k.val:ℝ))
    Summable f ∧ (∑' k, f k) < (loss i:ℝ) := by
  have g := all_omitted_copies (L:=(L:ℝ)) (b:=border i) (T:=clearance i)
    (t:=centerAt L (2*n+1) j+e) (by linarith only [l]) (border_nonneg i) wide
    (by unfold speed clearance; split <;> linarith only [pi_lt_d6]) (skip i n j)
    (fun _ r => distant (by linarith only [l]) jm hl hu he r)
  exact ⟨g.1,g.2.trans_lt (cost i)⟩

end
end SphericalDesigns.Construction.Low
