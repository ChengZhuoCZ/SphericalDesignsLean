import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1077 : Fast.Chunk cfg 1077 1 :=
  Fast.Band.valid (r:=21) (k:=14) (s:=2) (by decide +kernel)
theorem rows1078 : Fast.Chunk cfg 1078 1 :=
  Fast.Band.valid (r:=21) (k:=16) (s:=2) (by decide +kernel)
theorem rows1079 : Fast.Chunk cfg 1079 1 :=
  Fast.Band.valid (r:=21) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
