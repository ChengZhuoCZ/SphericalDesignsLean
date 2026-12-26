import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1275 : Fast.Chunk cfg 1275 1 :=
  Fast.Band.valid (r:=31) (k:=10) (s:=2) (by decide +kernel)
theorem rows1276 : Fast.Chunk cfg 1276 1 :=
  Fast.Band.valid (r:=31) (k:=12) (s:=2) (by decide +kernel)
theorem rows1277 : Fast.Chunk cfg 1277 1 :=
  Fast.Band.valid (r:=31) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
