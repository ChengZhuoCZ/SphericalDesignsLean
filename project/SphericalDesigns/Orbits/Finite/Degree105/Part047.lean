import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows278 : Fast.Chunk cfg 278 2 :=
  Fast.Band.valid (r:=5) (k:=68) (s:=2) (by decide +kernel)
theorem rows280 : Fast.Chunk cfg 280 2 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=2) (by decide +kernel)
theorem rows282 : Fast.Chunk cfg 282 2 :=
  Fast.Band.valid (r:=5) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
