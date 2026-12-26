import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows78 : Fast.Chunk cfg 78 1 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)
theorem rows79 : Fast.Chunk cfg 79 1 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=2) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 1 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
