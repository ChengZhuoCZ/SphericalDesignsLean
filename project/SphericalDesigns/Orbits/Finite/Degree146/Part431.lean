import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1293 : Fast.Chunk cfg 1293 1 :=
  Fast.Band.valid (r:=13) (k:=7) (s:=1) (by decide +kernel)
theorem rows1294 : Fast.Chunk cfg 1294 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=1) (by decide +kernel)
theorem rows1295 : Fast.Chunk cfg 1295 1 :=
  Fast.Band.valid (r:=13) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
