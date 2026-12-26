import SphericalDesigns.Arc.Plans

/-! Each of the at most 1216 rows has a uniform budget of 8·10⁻¹².
The second term allows for a charge of 10²⁰ multiplying the spectral
truncation error. -/
namespace SphericalDesigns.Construction.Arc

def leastScale (d : ℕ) := if d = 0 then (1:ℚ) else lQ d
def tailQ (d : ℕ) : ℚ :=
  1/10^12*(zQ d+uQ d)^15*(18+1001/1000*tQ d)/leastScale d + 1/10^27

def okCost (d : ℕ) :=
  1/100 ≤ leastScale d ∧ leastScale d ≤ 1 ∧
  0 ≤ zQ d ∧ 0 ≤ uQ d ∧ 0 ≤ lQ d ∧
  1001*sizeBound d*(tailQ d^2/(1/1000)) ≤ 8/10^12

instance (d : ℕ) : Decidable (okCost d) := by unfold okCost;infer_instance

set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem budgets : ∀ d : Fin 304, okCost d.val := by decide +kernel

end SphericalDesigns.Construction.Arc

