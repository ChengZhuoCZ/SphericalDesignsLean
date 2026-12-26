import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows12 : Fast.Chunk cfg 12 1 :=
  Fast.Band.valid (r:=0) (k:=26) (s:=2) (by decide +kernel)
theorem rows13 : Fast.Chunk cfg 13 1 :=
  Fast.Band.valid (r:=0) (k:=28) (s:=2) (by decide +kernel)
theorem rows14 : Fast.Chunk cfg 14 1 :=
  Fast.Band.valid (r:=0) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
