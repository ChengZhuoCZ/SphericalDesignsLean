import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1275 : Fast.Chunk cfg 1275 1 :=
  Fast.Band.valid (r:=14) (k:=2) (s:=1) (by decide +kernel)
theorem rows1276 : Fast.Chunk cfg 1276 1 :=
  Fast.Band.valid (r:=14) (k:=3) (s:=1) (by decide +kernel)
theorem rows1277 : Fast.Chunk cfg 1277 1 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
