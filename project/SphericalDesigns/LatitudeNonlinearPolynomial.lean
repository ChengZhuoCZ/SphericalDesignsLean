import SphericalDesigns.LatitudePolynomial.B03
import SphericalDesigns.LatitudePolynomial.B04
import SphericalDesigns.LatitudePolynomial.B05
import SphericalDesigns.LatitudePolynomial.B06
import SphericalDesigns.LatitudePolynomial.B07
import SphericalDesigns.LatitudePolynomial.B08
import SphericalDesigns.LatitudePolynomial.B09
import SphericalDesigns.LatitudePolynomial.B10
import SphericalDesigns.LatitudePolynomial.B11
import SphericalDesigns.LatitudePolynomial.B12
import SphericalDesigns.LatitudePolynomial.B13
import SphericalDesigns.LatitudePolynomial.B14
import SphericalDesigns.LatitudePolynomial.B15
namespace SphericalDesigns.Construction.Latitude
/-- The complete signed nonlinear coefficients, independently certified
symbolically for every input, not only at the numerical box centers. -/
theorem nonlinear_coefficients {n:ℕ}(lo:3≤n)(hi:n≤15)(z v s:ℝ)(var:s^2=1/4+2*v-z^2):
    rawMoment n z s=originLinear n z v+((terms n).map (value z v)).sum:=by
  interval_cases n
  · exact true3 z v s var
  · exact true4 z v s var
  · exact true5 z v s var
  · exact true6 z v s var
  · exact true7 z v s var
  · exact true8 z v s var
  · exact true9 z v s var
  · exact true10 z v s var
  · exact true11 z v s var
  · exact true12 z v s var
  · exact true13 z v s var
  · exact true14 z v s var
  · exact true15 z v s var
end SphericalDesigns.Construction.Latitude
