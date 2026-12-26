import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1077 : Fast.Chunk cfg 1077 1 :=
  Fast.Band.valid (r:=19) (k:=66) (s:=2) (by decide +kernel)
theorem rows1078 : Fast.Chunk cfg 1078 1 :=
  Fast.Band.valid (r:=19) (k:=68) (s:=2) (by decide +kernel)
theorem rows1079 : Fast.Chunk cfg 1079 1 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
