import SphericalDesigns.Dense.Through374
import SphericalDesigns.Dense.U425
import SphericalDesigns.Dense.U475
open SphericalDesigns
open SphericalDesigns.Dense
theorem first475 : Span 127 476 :=
  ((U200.append U300).append U375).append (U425.append U475)
theorem through474 (t : ℤ) (a : 1 ≤ t) (b : t ≤ 474) : PaperDesign t.toNat := by
  by_cases e : t ≤ 125
  · exact paperDesign_through_125 t a e
  exact first475.paper _ (by omega) (by omega) a
#print axioms first475
#print axioms through474
