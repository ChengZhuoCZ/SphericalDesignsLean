import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1245 : Fast.Chunk cfg 1245 1 :=
  Fast.Band.valid (r:=28) (k:=28) (s:=2) (by decide +kernel)
theorem rows1246 : Fast.Chunk cfg 1246 1 :=
  Fast.Band.valid (r:=29) (k:=0) (s:=2) (by decide +kernel)
theorem rows1247 : Fast.Chunk cfg 1247 1 :=
  Fast.Band.valid (r:=29) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
