import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1278 : Fast.Chunk cfg 1278 1 :=
  Fast.Band.valid (r:=14) (k:=5) (s:=1) (by decide +kernel)
theorem rows1279 : Fast.Chunk cfg 1279 1 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=1) (by decide +kernel)
theorem rows1280 : Fast.Chunk cfg 1280 1 :=
  Fast.Band.valid (r:=14) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
