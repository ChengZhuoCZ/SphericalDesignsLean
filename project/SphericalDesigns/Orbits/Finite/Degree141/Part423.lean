import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1269 : Fast.Chunk cfg 1269 1 :=
  Fast.Band.valid (r:=30) (k:=20) (s:=2) (by decide +kernel)
theorem rows1270 : Fast.Chunk cfg 1270 1 :=
  Fast.Band.valid (r:=31) (k:=0) (s:=2) (by decide +kernel)
theorem rows1271 : Fast.Chunk cfg 1271 1 :=
  Fast.Band.valid (r:=31) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
