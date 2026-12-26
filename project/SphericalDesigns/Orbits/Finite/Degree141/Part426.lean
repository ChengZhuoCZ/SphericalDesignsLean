import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1278 : Fast.Chunk cfg 1278 1 :=
  Fast.Band.valid (r:=31) (k:=16) (s:=2) (by decide +kernel)
theorem rows1279 : Fast.Chunk cfg 1279 1 :=
  Fast.Band.valid (r:=32) (k:=0) (s:=2) (by decide +kernel)
theorem rows1280 : Fast.Chunk cfg 1280 1 :=
  Fast.Band.valid (r:=32) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
