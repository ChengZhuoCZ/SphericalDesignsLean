import SphericalDesigns.Dense.Probe

namespace SphericalDesigns.Dense

def Span (a b : Nat) := ∀ L, a ≤ L → L < b → Completed L

theorem oneSpan {a : Nat} (h : Completed a) : Span a (a+1) := by
  intro L t u
  rw [show L=a by omega]
  exact h

theorem Span.append {a b c : Nat} (h : Span a b) (t : Span b c) : Span a c := by
  intro L lo hi
  exact (Nat.lt_or_ge L b).elim (h L lo) (fun v => t L v hi)

end SphericalDesigns.Dense
