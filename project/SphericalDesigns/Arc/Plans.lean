import SphericalDesigns.Arc.Scalar
import SphericalDesigns.Arc.Criterion

/-! A single plan covers every real sample in the manuscript boxes for
every physical order in the chosen group. The cross-term parameter is
allowed to vary by channel. -/
namespace SphericalDesigns.Construction.Arc
open Real Low Staggered
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

abbrev Tuning := Label → ℝ

def clip (x : ℝ) := max (1/1000:ℝ) (min 1 x)
def plan (r : Fin 4) (a h : ℕ) (ρ : Tuning) : Plan := fun (d,e,i) =>
  if d = 0 ∧ i then ⟨box d,e,false,epsilon e,0,1⟩
  else ⟨box d,e,i,epsilon e,scalar r a h d e i,clip (ρ (d,e,i))⟩

variable {L n m d q p a h : ℕ} {row : Fin 26} {X Y : ℕ → ℝ} {r : Fin 4} {i e : Bool}

lemma tariff_exact (r : Fin 4) (m d q p : ℕ) (e i : Bool)
    (nz : ¬ (d = 0 ∧ i)) :
    ∃ Q, (Q = q ∨ (d = 40 ∧ Q = p)) ∧
      tariff r d m q p e i = quantity d Q * unitPrice r d Q (m+1) e i := by
  have startp := start_min r
  by_cases z : d = 0
  · refine ⟨q,.inl rfl,?_⟩
    simp only [tariff,unitPrice,quantity,if_pos (show d < start r by omega),if_pos z,
      if_neg (show i ≠ true by tauto),single,channelPrice,if_pos (Or.inl z : d = 0 ∨ d = 40)]
    push_cast
    rfl
  by_cases t : d = 40
  · have lt : d < start r := by omega
    rcases le_total (single d m q) (single d m p) with le|le
    · refine ⟨q,.inl rfl,?_⟩
      simp only [tariff,unitPrice,quantity,if_pos lt,if_neg z,if_pos t,min_eq_left le,
        channelPrice,if_pos (Or.inr t : d = 0 ∨ d = 40)]
      unfold single;push_cast;ring
    · refine ⟨p,.inr ⟨t,rfl⟩,?_⟩
      simp only [tariff,unitPrice,quantity,if_pos lt,if_neg z,if_pos t,min_eq_right le,
        channelPrice,if_pos (Or.inr t : d = 0 ∨ d = 40)]
      unfold single;push_cast;ring
  refine ⟨q,.inl rfl,?_⟩
  simp [tariff,unitPrice,quantity,channelPrice,z,t]

theorem plan_covers (g : Counts.Grid L n row) (hi : row.val < 25) (big : 1000 ≤ L)
    (B : UniformCells row n X Y) (mp : m+1 < 310) (l : a ≤ m+1) (u : m+1 ≤ h)
    (ρ : Tuning) (south : Bool) :
    Covers (plan (index (m+1)) a h ρ) L n row (Counts.ordinate L n row X Y true)
      (Counts.ordinate L n row X Y false) m south := by
  intro d hd e i j W
  let r := index (m+1)
  have t : d < 304 := hd.trans_le (max_end r)
  by_cases z : d = 0 ∧ i
  · left
    have small : d < start r := z.1.symm ▸ lt_of_lt_of_le (by decide) (start_min r)
    exact ⟨by dsimp only [W];rw [tariff,if_pos small,if_pos z.1,if_pos z.2],
      by simp only [plan,if_pos z]⟩
  right
  obtain ⟨Q,eq,tar⟩ := tariff_exact r m d (Counts.q L n row j) (Counts.p L n row j) e i z
  obtain ⟨b,c,_⟩ := populations g hi big t south
  have pop : qLo d ≤ Q ∧ Q ≤ qHi d := by
    rcases eq with rfl|⟨k,rfl⟩
    · exact b
    · exact c k
  have ordinary : 45 ≤ d → Q = Counts.q L n row (site n south d) := by
    intro v;rcases eq with k|⟨k,_⟩
    · exact k
    · omega
  have w := weight_pair g hi big t pop.1 pop.2 ordinary e
  have f := station_box g hi big t south B
  simp only [Permits,plan,if_neg z]
  refine ⟨True.intro,True.intro,True.intro,f,?_⟩
  have y : W = quantity d Q * unitPrice r d Q (m+1) e i := tar
  rw [y]
  exact scalar_le t (Nat.succ_pos m) mp.le l u pop.1 pop.2 w f r i

end
end SphericalDesigns.Construction.Arc

