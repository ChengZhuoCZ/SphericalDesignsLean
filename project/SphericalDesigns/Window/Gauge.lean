import SphericalDesigns.Window.Context

/-! The same finite maximum proves nonsingularity and gives the
a priori bounds on the inhomogeneous system. -/
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}

def distance (n j : ℕ) := min j (n-j)
def limit (s : Bool) (j : ℕ) := (Projector.tol s j:ℝ)/10^9
def Bounded (z : Aux n) (r : ℝ) :=
  Amp z.2 r ∧ ∀ s (d : Fin (n+1)), |z.1 s d| ≤ r*limit s (distance n d.val)

lemma limit_range (s : Bool) (d : ℕ) : 0 < limit s d ∧ limit s d ≤ 16 := by
  unfold limit Projector.tol
  split_ifs <;> norm_num

lemma limit_interior (s : Bool) (h : 128 ≤ j) : limit s j = 1/1000 := by
  norm_num [limit,Projector.tol,h]

abbrev Slot (n : ℕ) := Option (Bool ⊕ Bool × Fin (n+1))
def ratioAt (l : ℝ) (z : Aux n) : Slot n → ℝ
  | none => |l|
  | some (.inl u) => |z.2 u|/860
  | some (.inr (s,d)) => |z.1 s d|/limit s (distance n d.val)

theorem upper {z : Aux n} {l : ℝ}
    (strict : ∀ r, |l| ≤ r → 0 < r → Bounded z r →
      (∀ u, |z.2 u| < r*860) ∧
      (∀ s (d : Fin (n+1)), |z.1 s d| < r*limit s (distance n d.val))) :
    Bounded z |l| := by
  obtain ⟨m,_,h⟩ := exists_max_image univ (ratioAt l z) univ_nonempty
  let r := ratioAt l z m
  have v : |l| ≤ r := h none (mem_univ _)
  have w : Bounded z r :=
    ⟨fun u => (div_le_iff₀ (by norm_num : (0:ℝ)<860)).mp (h (some (.inl u)) (mem_univ _)),
      fun s d => (div_le_iff₀ (limit_range ..).1).mp (h (some (.inr (s,d))) (mem_univ _))⟩
  suffices |l|=r by rw [this];exact w
  by_contra ne
  have y := strict r v ((abs_nonneg _).trans_lt (lt_of_le_of_ne v ne)) w
  have c : ratioAt l z m < r := by
    rcases m with _ | u | ⟨s,d⟩
    · exact lt_of_le_of_ne v ne
    · exact (div_lt_iff₀ (by norm_num : (0:ℝ)<860)).mpr (y.1 u)
    · exact (div_lt_iff₀ (limit_range ..).1).mpr (y.2 s d)
  exact lt_irrefl _ c

lemma Bounded.zero (a : Bounded z 0) : z = 0 := by
  apply Prod.ext
  · funext s d
    have t := a.2 s d
    rw [zero_mul,abs_nonpos_iff] at t
    exact t
  · funext u
    have t := a.1 u
    rw [zero_mul,abs_nonpos_iff] at t
    exact t

def atEnd (hn : 528 ≤ n) (u : Bool) (d : ℕ) (hd : d < 256) : Fin (n+1) :=
  ⟨reverse (n+1) u d,reverse_lt (by omega) u⟩

lemma at_end_dist (hn : 528 ≤ n) (u : Bool) (d : ℕ) (hd : d < 256) :
    distance n (atEnd hn u d hd).val = d := by
  cases u <;> simp only [atEnd,reverse,distance,if_true,Bool.false_eq_true,if_false] <;> omega

lemma at_end_neg (hn : 528 ≤ n) (u : Bool) (d : ℕ) (hd : d < 256) :
    point n u (-(d:ℤ)-1) = neg (atEnd hn u d hd) := by
  rw [neg_eq,point]
  change _ = ((-((reverse (n+1) u d:ℕ):ℤ)-1:ℤ):Cycle n)
  rw [rev_cast (by omega : d < n+1)]
  have h : 2*(n:Cycle n)+1 = 0 := by
    have e := ZMod.natCast_self (2*n+1)
    push_cast at e
    exact e
  cases u
  · rfl
  · simp only [turn,if_true]
    push_cast;linear_combination h

lemma end_exists (hn : 528 ≤ n) (d : Fin (n+1)) (a : distance n d.val < 128) :
    ∃ u, atEnd hn u (distance n d.val) (by omega) = d := by
  by_cases h : d.val ≤ n-d.val
  · refine ⟨false,Fin.ext ?_⟩
    simp [atEnd,reverse,distance,h]
  · refine ⟨true,Fin.ext ?_⟩
    simp only [atEnd,reverse,distance,if_true]
    omega

end
end SphericalDesigns.Construction.Window
