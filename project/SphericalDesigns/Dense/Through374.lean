import SphericalDesigns.Dense.Conclusion
import SphericalDesigns.Dense.U200
import SphericalDesigns.Dense.U300
import SphericalDesigns.Dense.U375
import SphericalDesigns.Orbits.Through125

/-! A smaller independently buildable portion of the finite proof,
including the transition between the two constructions. -/
namespace SphericalDesigns

theorem squareDesign_through_374 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 374) :
    HasSquareDesign t := by
  by_cases h : t ≤ 125
  · exact squareDesign_through_125 t lo h
  exact ((Dense.U200.append Dense.U300).append Dense.U375).design (by omega) (by omega)

theorem paperDesign_through_374 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 374) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_374 _ (by omega) (by omega))

end SphericalDesigns
