import Std

namespace SphericalDesigns

/-- Disjoint ownership of ranges for the combined proof. Degree 999 also has an
independent original certificate in Appendix C. -/
inductive ProofRange where
  | published | A | B | C | uniform
  deriving DecidableEq, Repr

def proofRange (t : Nat) : ProofRange :=
  if t ≤ 100 then .published else if t ≤ 256 then .A else if t ≤ 300 then .B
  else if t < 999 then .C else .uniform

theorem dispatched_ranges (t : Nat) (ht : 0 < t) :
    (proofRange t = .published ↔ 1 ≤ t ∧ t ≤ 100) ∧
    (proofRange t = .A ↔ 101 ≤ t ∧ t ≤ 256) ∧
    (proofRange t = .B ↔ 257 ≤ t ∧ t ≤ 300) ∧
    (proofRange t = .C ↔ 301 ≤ t ∧ t ≤ 998) ∧
    (proofRange t = .uniform ↔ 999 ≤ t) := by
  unfold proofRange
  repeat' split
  all_goals simp_all <;> omega

/-- A logical assembly lemma; it is *not* the design existence theorem. The four
unpublished existence arguments and one published argument must be supplied. -/
theorem assemble_ranges {P : Nat → Prop}
    (small : ∀ t, 1 ≤ t → t ≤ 100 → P t)
    (finiteA : ∀ t, 101 ≤ t → t ≤ 256 → P t)
    (finiteB : ∀ t, 257 ≤ t → t ≤ 300 → P t)
    (finiteC : ∀ t, 301 ≤ t → t ≤ 999 → P t)
    (tail : ∀ L, 1000 ≤ L → P (L - 1))
    (t : Nat) (ht : 1 ≤ t) : P t := by
  by_cases a : t ≤ 100
  · exact small t ht a
  by_cases b : t ≤ 256
  · exact finiteA t (by omega) b
  by_cases c : t ≤ 300
  · exact finiteB t (by omega) c
  by_cases d : t < 999
  · exact finiteC t (by omega) (by omega)
  exact tail (t+1) (by omega)

/-- The interval of possible integer grid offsets is covered by the 25 nominal
centers. Units here are millionths; endpoints are inclusive (shared). -/
theorem cover_integer_grid_offsets (j : Int) (lo : -1000 ≤ j) (hi : j ≤ 1000) :
    ∃ k : Int, 0 ≤ k ∧ k ≤ 24 ∧
      (-960 + 80*k) - 40 ≤ j ∧ j ≤ (-960 + 80*k) + 40 := by
  by_cases h : j = 1000
  · exact ⟨24, by omega⟩
  exact ⟨(j+1000) / 80, by omega⟩

end SphericalDesigns
