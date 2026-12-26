import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1293 : Fast.Chunk cfg 1293 1 :=
  Fast.Band.valid (r:=34) (k:=4) (s:=2) (by decide +kernel)
theorem rows1294 : Fast.Chunk cfg 1294 1 :=
  Fast.Band.valid (r:=35) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
