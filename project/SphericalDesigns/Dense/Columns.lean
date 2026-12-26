import SphericalDesigns.Dense.Values

/-! Entrywise errors in the exact real sample vectors. -/
namespace SphericalDesigns.Dense
open Real Finset
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def rawCol (d b : ℕ) (z : ℤ) (j : ℕ) : ℝ := field d b z j / T
def Spot.north (g : Spot) (s : Bool) (p j : ℕ) := comb s (g.a.v0 p j) (g.b.v0 p j)
def Spot.east (g : Spot) (s : Bool) (p j : ℕ) := comb s (g.a.h0 p j) (g.b.h0 p j)
def Spot.first (g : Spot) (p j : ℕ) :=
  if g.q < 110 then g.a.f0 p j - g.b.f0 p j else 0
def Site.north (t : Site) (s : Bool) := if s then t.a else t.b
def Site.east (t : Site) (s : Bool) := if s then t.s else t.t

structure Near (d : ℕ) (X e : ℝ) (x y : Vec) : Prop where
  cap : ∀ j < d, |y j| ≤ X
  diff : ∀ j < d, |x j-y j| ≤ e

variable {a b : Beam} {d p L j : ℕ} {z : ℤ} {g : Spot} {t : Site} {s : Bool}

lemma comb_le {x y X Y : ℝ} (s : Bool) (a : |x| ≤ X) (b : |y| ≤ Y) :
    |comb s x y| ≤ X+Y := by unfold comb;split;exact add_bound a b;exact sub_bound a b

lemma comb_diff {x y v w X Y : ℝ} (s : Bool) (a : |x-v| ≤ X) (b : |y-w| ≤ Y) :
    |comb s x y - comb s v w| ≤ X+Y := by
  rw [show comb s x y - comb s v w = comb s (x-v) (y-w) by unfold comb;split <;> ring]
  exact comb_le s a b

lemma diff_add {x y z X Y : ℝ} (a : |x-y| ≤ X) (b : |y-z| ≤ Y) : |x-z| ≤ X+Y :=
  (abs_sub_le ..).trans (add_le_add a b)

lemma Test.north_near (v : Test d p g t) (k : Placed L g) (u : Small d t)
    (r : p ≤ 1) (w : d ≤ 512) (s : Bool) :
    Near d 2048 (5/10^24) (rawCol d 94 (t.north s)) (g.north s p) := by
  constructor <;> intro j hj <;> obtain ⟨l,b⟩ := v.valid (by omega) k
  · exact (comb_le s (l.caps r w hj).2.1 (b.caps r w hj).2.1).trans (by norm_num)
  have f := deriv_entry (s:=s) r w l b
    (show Code d 94 (t.north s) by cases s;exact u.b;exact u.a)
    (by cases s;exact v.u;exact v.v) hj
  have e : |(2:ℝ)^28 * field d 94 (t.north s) j -
      freq p j * (comb s (g.a.v d p j) (g.b.v d p j) : ℤ)| ≤ 2^29 := by
    unfold freq;exact_mod_cast f
  have q :
      |rawCol d 94 (t.north s) j -
        comb s (freq p j*((g.a.v d p j:ℝ)/Z)) (freq p j*((g.b.v d p j:ℝ)/Z))| ≤ 2/T := by
    rw [abs_le] at e ⊢
    unfold rawCol
    cases s <;> simp only [comb,Bool.false_eq_true,if_false,if_true,Int.cast_add,Int.cast_sub] at *
    all_goals unfold T Z;constructor <;> linarith only [e.1,e.2]
  exact (diff_add q (comb_diff s (l.accuracy r w hj).2.1
    (b.accuracy r w hj).2.1)).trans (by norm_num [T])

lemma Test.east_near (v : Test d p g t) (k : Placed L g) (u : Small d t)
    (r : p ≤ 1) (w : d ≤ 512) (s : Bool) :
    Near d 1024 (2/10^24) (rawCol d 94 (t.east s)) (g.east s p) := by
  constructor <;> intro j hj <;> obtain ⟨l,b⟩ := v.valid (by omega) k
  · exact (comb_le s (l.caps r w hj).2.2 (b.caps r w hj).2.2).trans (by norm_num)
  have f := east_entry (s:=s) l b
    (show Code d 94 (t.east s) by cases s;exact u.t;exact u.s)
    (by cases s;exact v.k;exact v.h) hj
  have e : |(2:ℝ)^138 * field d 94 (t.east s) j -
      (comb s (g.a.h d p j) (g.b.h d p j) : ℤ)| ≤ 2^139 := by exact_mod_cast f
  have q :
      |rawCol d 94 (t.east s) j -
        comb s ((g.a.h d p j:ℝ)/Z^2) ((g.b.h d p j:ℝ)/Z^2)| ≤ 2/T := by
    rw [abs_le] at e ⊢
    unfold rawCol
    cases s <;> simp only [comb,Bool.false_eq_true,if_false,if_true,Int.cast_add,Int.cast_sub] at *
    all_goals unfold T Z;constructor <;> linarith only [e.1,e.2]
  exact (diff_add q (comb_diff s (l.accuracy r w hj).2.2
    (b.accuracy r w hj).2.2)).trans (by norm_num [T])

lemma Test.fee_near (v : Test d p g t) (k : Placed L g) (u : Small d t)
    (r : p ≤ 1) (w : d ≤ 512) :
    Near d 2 (1/10^24) (rawCol d 84 t.f) (g.first p) := by
  by_cases paid : g.q < 110
  · unfold Spot.first; simp only [if_pos paid]
    constructor <;> intro j hj <;> obtain ⟨l,b⟩ := v.valid (by omega) k
    · exact (sub_bound (l.caps r w hj).1 (b.caps r w hj).1).trans (by norm_num)
    have f := fee_entry l b u.f (v.f paid) hj
    have e : |(2:ℝ)^28 * field d 84 t.f j - ((g.a.f d p j:ℝ)-g.b.f d p j)| ≤ 2^29 := by
      exact_mod_cast f
    have q : |rawCol d 84 t.f j - ((g.a.f d p j:ℝ)/Z-(g.b.f d p j:ℝ)/Z)| ≤ 2/T := by
      rw [abs_le] at e ⊢
      unfold rawCol T Z
      constructor <;> linarith only [e.1,e.2]
    exact (diff_add q (comb_diff false (l.accuracy r w hj).1
      (b.accuracy r w hj).1)).trans (by norm_num [T])
  · constructor <;> intro j hj <;>
      norm_num [rawCol,v.z (not_lt.mp paid),code_null d 84 j hj (by decide),Spot.first,paid]

end
end SphericalDesigns.Dense
