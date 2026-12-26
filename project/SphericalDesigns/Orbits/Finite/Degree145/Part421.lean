import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1263 : Fast.Chunk cfg 1263 1 :=
  Fast.Band.valid (r:=26) (k:=32) (s:=2) (by decide +kernel)
theorem rows1264 : Fast.Chunk cfg 1264 1 :=
  Fast.Band.valid (r:=26) (k:=34) (s:=2) (by decide +kernel)
theorem rows1265 : Fast.Chunk cfg 1265 1 :=
  Fast.Band.valid (r:=26) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
