import SphericalDesigns.Aliases.Budget
import SphericalDesigns.Arc.Populations

/-! The first 21 levels, in coordinates oriented toward the interior
from either pole. Site radii include the full displacement box. -/
namespace SphericalDesigns.Construction.Aliases
open Real Finset Arc Low SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 32768

def count (L n : ℕ) (i : Fin 26) (j : ℕ) (e : Bool) :=
  if e then Counts.q L n i j else Counts.p L n i j
def shift (n j : ℕ) (e : Bool) := if e then Counts.phaseA n j else Counts.phaseB n j
def θ (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j : ℕ) (e : Bool) :=
  Counts.ordinate L n i X Y e j / L

def slopeQ (d : ℕ) : ℚ := if d < 6 then 28/10 else if d < 10 then 1455/1000 else 142/100

theorem small_data : ∀ i : Fin 21,
    let d := i.val
    least d ≤ qLo d ∧
    slopeQ d * (1001/1000*(tQ d+zQ d+uQ d)) ≤ (start d (qLo d):ℚ) := by
  decide +kernel

lemma slope_cast (d : ℕ) : (slopeQ d:ℝ) = slope d := by
  unfold slopeQ slope;split_ifs <;> norm_num

variable {L n j d : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {a b : ℝ}

lemma from_level (jn : j < n) : ∃ s, j = site n s (levelN n j) := by
  by_cases l : j ≤ n-1-j
  · exact ⟨false,by simp [site,levelN,l]⟩
  · exact ⟨true,by simp only [site,if_true,levelN];omega⟩

lemma fit_limit (h : Fits (box d) a b) :
    a ≤ (tQ d:ℝ)+zQ d+uQ d ∧ b ≤ (tQ d:ℝ)+zQ d+uQ d := by
  obtain ⟨δ,s,G,l⟩ := h
  have u := (le_abs_self δ).trans G.shift
  have p := G.sp
  have q := G.high
  simp only [box] at u q l
  rcases l with t|t <;> constructor <;> linarith only [p,q,t,u]

lemma sin_turn (lp : 0 < (L:ℝ)) (ha : a / L ∈ Set.Icc 0 π) (s : Bool) :
    L*|sin (a / L)| ≤ turn L s a := by
  have t : turn L s a / L = if s then π-a/L else a/L := by
    cases s
    · rfl
    · simp only [turn,if_true];field_simp
  have z : 0 ≤ turn L s a / L := by rw [t];split;exact sub_nonneg.mpr ha.2;exact ha.1
  have eq : sin (turn L s a / L) = sin (a / L) := by rw [t];split;exact sin_pi_sub _;rfl
  rw [abs_of_nonneg (sin_nonneg_of_nonneg_of_le_pi ha.1 ha.2),mul_comm,←le_div_iff₀ lp,←eq]
  exact sin_le z

theorem poles (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (U : UniformCells i n X Y) (hd : d < 21) (s e : Bool)
    (p : count L n i (site n s d) e ≠ 0) :
    least d ≤ count L n i (site n s d) e ∧
      cone L d (count L n i (site n s d) e) (θ L n i X Y (site n s d) e) := by
  have h : d < 304 := by omega
  have dn := size_n g big
  have jn := site_lt (n:=n) (d:=d) (by omega) s
  let j := site n s d
  let a := Counts.ordinate L n i X Y e j
  obtain ⟨bound,_,paired⟩ := populations g hi big h s
  have q : qLo d ≤ count L n i j e := by
    cases e
    · by_cases z : d = 0
      · have l : levelN n j = 0 := (ordinary_small dn (by omega : d < 214) s).trans z
        exact False.elim (p ((g.sizes jn).1 l).2)
      · exact bound.1.trans_eq (paired z (by omega)).symm
    · exact bound.1
  obtain ⟨r,c⟩ := small_data ⟨d,hd⟩
  refine ⟨r.trans q,?_⟩
  have l := (Rat.cast_le (K:=ℝ)).mpr c
  dsimp only at l
  rw [Rat.cast_mul,slope_cast] at l
  push_cast at l
  have eq : β L n*relative L n s a = turn L s a := by
    rw [relative,mul_div_cancel₀ _ (beta g).1.ne']
  have b : β L n ≤ 1001/1000 := by simpa [Transition.inflation] using (beta g).2.1
  have v : relative L n s a ≤ (tQ d:ℝ)+zQ d+uQ d := by
    have t := fit_limit (station_box g hi big h s U)
    cases e
    · exact t.2
    · exact t.1
  have z : 0 ≤ (tQ d:ℝ)+zQ d+uQ d := by unfold tQ zQ uQ;push_cast;positivity
  have k := sin_turn g.positive (g.angle (U.inCells hi) jn e) s
  rw [←eq] at k
  rw [cone,mul_assoc]
  refine (mul_le_mul_of_nonneg_left (k.trans ((mul_le_mul_of_nonneg_left v (beta g).1.le).trans
    (mul_le_mul_of_nonneg_right b z))) (slope_pos d).le).trans (l.trans ?_)
  exact_mod_cast (show start d (qLo d) ≤ start d (count L n i j e) by
    unfold start;split <;> omega)

end
end SphericalDesigns.Construction.Aliases

