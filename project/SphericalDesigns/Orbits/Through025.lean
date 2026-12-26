import SphericalDesigns.FirstDegrees
import SphericalDesigns.Orbits.Finite.Degree010
import SphericalDesigns.Orbits.Finite.Degree011
import SphericalDesigns.Orbits.Finite.Degree012
import SphericalDesigns.Orbits.Finite.Degree013
import SphericalDesigns.Orbits.Finite.Degree014
import SphericalDesigns.Orbits.Finite.Degree015
import SphericalDesigns.Orbits.Finite.Degree016
import SphericalDesigns.Orbits.Finite.Degree017
import SphericalDesigns.Orbits.Finite.Degree018
import SphericalDesigns.Orbits.Finite.Degree019
import SphericalDesigns.Orbits.Finite.Degree020
import SphericalDesigns.Orbits.Finite.Degree021
import SphericalDesigns.Orbits.Finite.Degree022
import SphericalDesigns.Orbits.Finite.Degree023
import SphericalDesigns.Orbits.Finite.Degree024
import SphericalDesigns.Orbits.Finite.Degree025

namespace SphericalDesigns
open Orbits

theorem squareDesign_through_25 (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ 25) :
    HasSquareDesign t := by
  by_cases h : t ≤ 9
  · exact squareDesign_one_to_nine t lo h
  have ht : 10 ≤ t := by omega
  interval_cases t
  · exact Degree010.design
  · exact Degree011.design
  · exact Degree012.design
  · exact Degree013.design
  · exact Degree014.design
  · exact Degree015.design
  · exact Degree016.design
  · exact Degree017.design
  · exact Degree018.design
  · exact Degree019.design
  · exact Degree020.design
  · exact Degree021.design
  · exact Degree022.design
  · exact Degree023.design
  · exact Degree024.design
  · exact Degree025.design

theorem paperDesign_through_25 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 25) :
    PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (squareDesign_through_25 _ (by omega) (by omega))

end SphericalDesigns
