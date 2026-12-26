import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1050 : Fast.Chunk cfg 1050 1 :=
  Fast.Band.valid (r:=19) (k:=12) (s:=2) (by decide +kernel)
theorem rows1051 : Fast.Chunk cfg 1051 1 :=
  Fast.Band.valid (r:=19) (k:=14) (s:=2) (by decide +kernel)
theorem rows1052 : Fast.Chunk cfg 1052 1 :=
  Fast.Band.valid (r:=19) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
