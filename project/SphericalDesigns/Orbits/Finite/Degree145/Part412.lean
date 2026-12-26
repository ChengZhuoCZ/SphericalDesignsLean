import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1236 : Fast.Chunk cfg 1236 1 :=
  Fast.Band.valid (r:=25) (k:=24) (s:=2) (by decide +kernel)
theorem rows1237 : Fast.Chunk cfg 1237 1 :=
  Fast.Band.valid (r:=25) (k:=26) (s:=2) (by decide +kernel)
theorem rows1238 : Fast.Chunk cfg 1238 1 :=
  Fast.Band.valid (r:=25) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
