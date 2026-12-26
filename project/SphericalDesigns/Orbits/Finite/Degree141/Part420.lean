import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1260 : Fast.Chunk cfg 1260 1 :=
  Fast.Band.valid (r:=30) (k:=2) (s:=2) (by decide +kernel)
theorem rows1261 : Fast.Chunk cfg 1261 1 :=
  Fast.Band.valid (r:=30) (k:=4) (s:=2) (by decide +kernel)
theorem rows1262 : Fast.Chunk cfg 1262 1 :=
  Fast.Band.valid (r:=30) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
