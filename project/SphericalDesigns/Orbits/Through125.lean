import SphericalDesigns.Orbits.Through120
import SphericalDesigns.Orbits.Finite.Degree121
import SphericalDesigns.Orbits.Finite.Degree122
import SphericalDesigns.Orbits.Finite.Degree123
import SphericalDesigns.Orbits.Finite.Degree124
import SphericalDesigns.Orbits.Finite.Degree125

namespace SphericalDesigns
open Orbits

theorem squareDesign_through_125 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 125) :
    HasSquareDesign t := by
  by_cases h : t ≤ 120
  · exact squareDesign_through_120 t lo h
  have ht : 121 ≤ t := by omega
  interval_cases t
  · exact Degree121.design
  · exact Degree122.design
  · exact Degree123.design
  · exact Degree124.design
  · exact Degree125.design

theorem paperDesign_through_125 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 125) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_125 _ (by omega) (by omega))

end SphericalDesigns
