import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1263 : Fast.Chunk cfg 1263 1 :=
  Fast.Band.valid (r:=30) (k:=8) (s:=2) (by decide +kernel)
theorem rows1264 : Fast.Chunk cfg 1264 1 :=
  Fast.Band.valid (r:=30) (k:=10) (s:=2) (by decide +kernel)
theorem rows1265 : Fast.Chunk cfg 1265 1 :=
  Fast.Band.valid (r:=30) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
