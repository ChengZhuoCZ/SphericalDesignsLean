import SphericalDesigns.Manuscript
import SphericalDesigns.LowDegree
import SphericalDesigns.DegreeTwo
import SphericalDesigns.LowExamples
import SphericalDesigns.LowDegree6
import SphericalDesigns.LowDegree7
import SphericalDesigns.LowDegree8
import SphericalDesigns.LowDegree9

namespace SphericalDesigns

theorem squareDesign_one_to_nine (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 9) :
    HasSquareDesign t := by
  interval_cases t
  · exact degree_one
  · exact DegreeTwo.exists_nine
  · exact Polar.degree3
  · exact Polar.degree4
  · exact Polar.degree5
  · exact Polar.degree6
  · exact Polar.degree7
  · exact Polar.degree8
  · exact Polar.degree9

theorem paperDesign_one_to_nine (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 9) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_one_to_nine _ (by omega) (by omega))

end SphericalDesigns
