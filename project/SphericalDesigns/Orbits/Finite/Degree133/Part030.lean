import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 1 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 1 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 1 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
