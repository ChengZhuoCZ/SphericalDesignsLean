import SphericalDesigns.Orbits.Through080
import SphericalDesigns.Orbits.Finite.Degree081
import SphericalDesigns.Orbits.Finite.Degree082
import SphericalDesigns.Orbits.Finite.Degree083
import SphericalDesigns.Orbits.Finite.Degree084
import SphericalDesigns.Orbits.Finite.Degree085
import SphericalDesigns.Orbits.Finite.Degree086
import SphericalDesigns.Orbits.Finite.Degree087
import SphericalDesigns.Orbits.Finite.Degree088
import SphericalDesigns.Orbits.Finite.Degree089
import SphericalDesigns.Orbits.Finite.Degree090
import SphericalDesigns.Orbits.Finite.Degree091
import SphericalDesigns.Orbits.Finite.Degree092
import SphericalDesigns.Orbits.Finite.Degree093
import SphericalDesigns.Orbits.Finite.Degree094
import SphericalDesigns.Orbits.Finite.Degree095
import SphericalDesigns.Orbits.Finite.Degree096
import SphericalDesigns.Orbits.Finite.Degree097
import SphericalDesigns.Orbits.Finite.Degree098
import SphericalDesigns.Orbits.Finite.Degree099
import SphericalDesigns.Orbits.Finite.Degree100

namespace SphericalDesigns
open Orbits

theorem squareDesign_through_100 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 100) :
    HasSquareDesign t := by
  by_cases h : t ≤ 80
  · exact squareDesign_through_80 t lo h
  have ht : 81 ≤ t := by omega
  interval_cases t
  · exact Degree081.design
  · exact Degree082.design
  · exact Degree083.design
  · exact Degree084.design
  · exact Degree085.design
  · exact Degree086.design
  · exact Degree087.design
  · exact Degree088.design
  · exact Degree089.design
  · exact Degree090.design
  · exact Degree091.design
  · exact Degree092.design
  · exact Degree093.design
  · exact Degree094.design
  · exact Degree095.design
  · exact Degree096.design
  · exact Degree097.design
  · exact Degree098.design
  · exact Degree099.design
  · exact Degree100.design

theorem paperDesign_through_100 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 100) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_100 _ (by omega) (by omega))

end SphericalDesigns
