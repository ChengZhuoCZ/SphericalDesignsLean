import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows137 : Fast.Chunk cfg 137 2 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)
theorem rows141 : Fast.Chunk cfg 141 2 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
