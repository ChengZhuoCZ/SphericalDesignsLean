import SphericalDesigns.PolygonAngles
import SphericalDesigns.MeasuredColumns
import SphericalDesigns.LatitudeOrbit

namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section

lemma phaseat(q m:ℕ)(s:ℝ)(i:Fin q):
 phase m (polygonAngle q s i)=(rootUnity q)^(i.val*m)*phase m (anchorAngle q s):=by
 rw[pow_mul,←longitude_phase]
 unfold phase polygonAngle anchorAngle longitude
 rw[←Complex.exp_nat_mul,←Complex.exp_add]
 congr 1;push_cast;ring

end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
