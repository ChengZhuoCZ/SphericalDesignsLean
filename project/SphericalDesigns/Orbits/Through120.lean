import SphericalDesigns.Orbits.Through100
import SphericalDesigns.Orbits.Finite.Degree101
import SphericalDesigns.Orbits.Finite.Degree102
import SphericalDesigns.Orbits.Finite.Degree103
import SphericalDesigns.Orbits.Finite.Degree104
import SphericalDesigns.Orbits.Finite.Degree105
import SphericalDesigns.Orbits.Finite.Degree106
import SphericalDesigns.Orbits.Finite.Degree107
import SphericalDesigns.Orbits.Finite.Degree108
import SphericalDesigns.Orbits.Finite.Degree109
import SphericalDesigns.Orbits.Finite.Degree110
import SphericalDesigns.Orbits.Finite.Degree111
import SphericalDesigns.Orbits.Finite.Degree112
import SphericalDesigns.Orbits.Finite.Degree113
import SphericalDesigns.Orbits.Finite.Degree114
import SphericalDesigns.Orbits.Finite.Degree115
import SphericalDesigns.Orbits.Finite.Degree116
import SphericalDesigns.Orbits.Finite.Degree117
import SphericalDesigns.Orbits.Finite.Degree118
import SphericalDesigns.Orbits.Finite.Degree119
import SphericalDesigns.Orbits.Finite.Degree120

namespace SphericalDesigns
open Orbits

theorem squareDesign_through_120 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 120) :
    HasSquareDesign t := by
  by_cases h : t ≤ 100
  · exact squareDesign_through_100 t lo h
  have ht : 101 ≤ t := by omega
  interval_cases t
  · exact Degree101.design
  · exact Degree102.design
  · exact Degree103.design
  · exact Degree104.design
  · exact Degree105.design
  · exact Degree106.design
  · exact Degree107.design
  · exact Degree108.design
  · exact Degree109.design
  · exact Degree110.design
  · exact Degree111.design
  · exact Degree112.design
  · exact Degree113.design
  · exact Degree114.design
  · exact Degree115.design
  · exact Degree116.design
  · exact Degree117.design
  · exact Degree118.design
  · exact Degree119.design
  · exact Degree120.design

theorem paperDesign_through_120 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 120) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_120 _ (by omega) (by omega))

end SphericalDesigns
