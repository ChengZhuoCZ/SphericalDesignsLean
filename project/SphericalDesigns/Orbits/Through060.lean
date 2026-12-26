import SphericalDesigns.Orbits.Through040
import SphericalDesigns.Orbits.Finite.Degree041
import SphericalDesigns.Orbits.Finite.Degree042
import SphericalDesigns.Orbits.Finite.Degree043
import SphericalDesigns.Orbits.Finite.Degree044
import SphericalDesigns.Orbits.Finite.Degree045
import SphericalDesigns.Orbits.Finite.Degree046
import SphericalDesigns.Orbits.Finite.Degree047
import SphericalDesigns.Orbits.Finite.Degree048
import SphericalDesigns.Orbits.Finite.Degree049
import SphericalDesigns.Orbits.Finite.Degree050
import SphericalDesigns.Orbits.Finite.Degree051
import SphericalDesigns.Orbits.Finite.Degree052
import SphericalDesigns.Orbits.Finite.Degree053
import SphericalDesigns.Orbits.Finite.Degree054
import SphericalDesigns.Orbits.Finite.Degree055
import SphericalDesigns.Orbits.Finite.Degree056
import SphericalDesigns.Orbits.Finite.Degree057
import SphericalDesigns.Orbits.Finite.Degree058
import SphericalDesigns.Orbits.Finite.Degree059
import SphericalDesigns.Orbits.Finite.Degree060

namespace SphericalDesigns
open Orbits

theorem squareDesign_through_60 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 60) :
    HasSquareDesign t := by
  by_cases h : t ≤ 40
  · exact squareDesign_through_40 t lo h
  have ht : 41 ≤ t := by omega
  interval_cases t
  · exact Degree041.design
  · exact Degree042.design
  · exact Degree043.design
  · exact Degree044.design
  · exact Degree045.design
  · exact Degree046.design
  · exact Degree047.design
  · exact Degree048.design
  · exact Degree049.design
  · exact Degree050.design
  · exact Degree051.design
  · exact Degree052.design
  · exact Degree053.design
  · exact Degree054.design
  · exact Degree055.design
  · exact Degree056.design
  · exact Degree057.design
  · exact Degree058.design
  · exact Degree059.design
  · exact Degree060.design

theorem paperDesign_through_60 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 60) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_60 _ (by omega) (by omega))

end SphericalDesigns
