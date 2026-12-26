import SphericalDesigns.Orbits.Through060
import SphericalDesigns.Orbits.Finite.Degree061
import SphericalDesigns.Orbits.Finite.Degree062
import SphericalDesigns.Orbits.Finite.Degree063
import SphericalDesigns.Orbits.Finite.Degree064
import SphericalDesigns.Orbits.Finite.Degree065
import SphericalDesigns.Orbits.Finite.Degree066
import SphericalDesigns.Orbits.Finite.Degree067
import SphericalDesigns.Orbits.Finite.Degree068
import SphericalDesigns.Orbits.Finite.Degree069
import SphericalDesigns.Orbits.Finite.Degree070
import SphericalDesigns.Orbits.Finite.Degree071
import SphericalDesigns.Orbits.Finite.Degree072
import SphericalDesigns.Orbits.Finite.Degree073
import SphericalDesigns.Orbits.Finite.Degree074
import SphericalDesigns.Orbits.Finite.Degree075
import SphericalDesigns.Orbits.Finite.Degree076
import SphericalDesigns.Orbits.Finite.Degree077
import SphericalDesigns.Orbits.Finite.Degree078
import SphericalDesigns.Orbits.Finite.Degree079
import SphericalDesigns.Orbits.Finite.Degree080

namespace SphericalDesigns
open Orbits

theorem squareDesign_through_80 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 80) :
    HasSquareDesign t := by
  by_cases h : t ≤ 60
  · exact squareDesign_through_60 t lo h
  have ht : 61 ≤ t := by omega
  interval_cases t
  · exact Degree061.design
  · exact Degree062.design
  · exact Degree063.design
  · exact Degree064.design
  · exact Degree065.design
  · exact Degree066.design
  · exact Degree067.design
  · exact Degree068.design
  · exact Degree069.design
  · exact Degree070.design
  · exact Degree071.design
  · exact Degree072.design
  · exact Degree073.design
  · exact Degree074.design
  · exact Degree075.design
  · exact Degree076.design
  · exact Degree077.design
  · exact Degree078.design
  · exact Degree079.design
  · exact Degree080.design

theorem paperDesign_through_80 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 80) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_80 _ (by omega) (by omega))

end SphericalDesigns
