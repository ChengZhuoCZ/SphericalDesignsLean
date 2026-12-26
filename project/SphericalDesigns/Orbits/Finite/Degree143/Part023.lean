import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows137 : Fast.Chunk cfg 137 2 :=
  Fast.Band.valid (r:=1) (k:=132) (s:=2) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 2 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows141 : Fast.Chunk cfg 141 2 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
