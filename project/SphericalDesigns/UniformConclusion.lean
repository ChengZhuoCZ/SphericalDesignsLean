import SphericalDesigns.Triangle.All
import SphericalDesigns.Window.All

/-! The uniform part of the merged manuscript, including the overlap at t = 999. -/
namespace SphericalDesigns
open Construction

theorem squareDesign_from_999 (t : ℕ) (ht : 999 ≤ t) : HasSquareDesign t :=
  Window.of_checks t ht Window.complete Triangle.matrices

theorem paperDesign_from_999 (t : ℤ) (ht : 999 ≤ t) : PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_from_999 _ (by omega))

end SphericalDesigns
