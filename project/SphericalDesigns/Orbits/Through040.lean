import SphericalDesigns.Orbits.Through025
import SphericalDesigns.Orbits.Finite.Degree026
import SphericalDesigns.Orbits.Finite.Degree027
import SphericalDesigns.Orbits.Finite.Degree028
import SphericalDesigns.Orbits.Finite.Degree029
import SphericalDesigns.Orbits.Finite.Degree030
import SphericalDesigns.Orbits.Finite.Degree031
import SphericalDesigns.Orbits.Finite.Degree032
import SphericalDesigns.Orbits.Finite.Degree033
import SphericalDesigns.Orbits.Finite.Degree034
import SphericalDesigns.Orbits.Finite.Degree035
import SphericalDesigns.Orbits.Finite.Degree036
import SphericalDesigns.Orbits.Finite.Degree037
import SphericalDesigns.Orbits.Finite.Degree038
import SphericalDesigns.Orbits.Finite.Degree039
import SphericalDesigns.Orbits.Finite.Degree040

namespace SphericalDesigns
open Orbits

theorem squareDesign_through_40 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 40) :
    HasSquareDesign t := by
  by_cases h : t ≤ 25
  · exact squareDesign_through_25 t lo h
  have ht : 26 ≤ t := by omega
  interval_cases t
  · exact Degree026.design
  · exact Degree027.design
  · exact Degree028.design
  · exact Degree029.design
  · exact Degree030.design
  · exact Degree031.design
  · exact Degree032.design
  · exact Degree033.design
  · exact Degree034.design
  · exact Degree035.design
  · exact Degree036.design
  · exact Degree037.design
  · exact Degree038.design
  · exact Degree039.design
  · exact Degree040.design

theorem paperDesign_through_40 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 40) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_40 _ (by omega) (by omega))

end SphericalDesigns
