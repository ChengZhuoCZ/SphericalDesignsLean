import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows582 : Fast.Chunk cfg 582 3 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)
theorem rows585 : Fast.Chunk cfg 585 2 :=
  Fast.Band.valid (r:=11) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
