import SphericalDesigns.TransitionBoxPhysical
import SphericalDesigns.TransitionMonomial.B00
import SphericalDesigns.TransitionMonomial.B01
import SphericalDesigns.TransitionMonomial.B02
import SphericalDesigns.TransitionMonomial.B03
import SphericalDesigns.TransitionMonomial.B04
import SphericalDesigns.TransitionMonomial.B05
import SphericalDesigns.TransitionMonomial.B06
import SphericalDesigns.TransitionMonomial.B07
import SphericalDesigns.TransitionMonomial.B08
import SphericalDesigns.TransitionMonomial.B09
import SphericalDesigns.TransitionMonomial.B10
import SphericalDesigns.TransitionMonomial.B11
import SphericalDesigns.TransitionMonomial.B12
import SphericalDesigns.TransitionMonomial.B13
import SphericalDesigns.TransitionMonomial.B14
import SphericalDesigns.TransitionMonomial.B15
import SphericalDesigns.TransitionMonomial.B16
import SphericalDesigns.TransitionMonomial.B17
import SphericalDesigns.TransitionMonomial.B18
import SphericalDesigns.TransitionMonomial.B19
import SphericalDesigns.TransitionMonomial.B20
import SphericalDesigns.TransitionMonomial.B21
import SphericalDesigns.TransitionMonomial.B22
import SphericalDesigns.TransitionMonomial.B23
import SphericalDesigns.TransitionMonomial.B24
import SphericalDesigns.TransitionMonomial.B25
namespace SphericalDesigns.Construction.Transition.Geom.Tables
theorem all_monomials (k:Fin 26)(d:Fin 126):(atRing (grid k) d).monomialCell (mass0 k d) d:=by
  fin_cases k
  · exact extra00 d
  · exact extra01 d
  · exact extra02 d
  · exact extra03 d
  · exact extra04 d
  · exact extra05 d
  · exact extra06 d
  · exact extra07 d
  · exact extra08 d
  · exact extra09 d
  · exact extra10 d
  · exact extra11 d
  · exact extra12 d
  · exact extra13 d
  · exact extra14 d
  · exact extra15 d
  · exact extra16 d
  · exact extra17 d
  · exact extra18 d
  · exact extra19 d
  · exact extra20 d
  · exact extra21 d
  · exact extra22 d
  · exact extra23 d
  · exact extra24 d
  · exact extra25 d
end SphericalDesigns.Construction.Transition.Geom.Tables
