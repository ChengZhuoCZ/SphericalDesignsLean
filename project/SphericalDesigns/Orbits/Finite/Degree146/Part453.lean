import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1359 : Fast.Chunk cfg 1359 1 :=
  Fast.Band.valid (r:=14) (k:=30) (s:=1) (by decide +kernel)
theorem rows1360 : Fast.Chunk cfg 1360 1 :=
  Fast.Band.valid (r:=14) (k:=31) (s:=1) (by decide +kernel)
theorem rows1361 : Fast.Chunk cfg 1361 1 :=
  Fast.Band.valid (r:=14) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
