import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1353 : Fast.Chunk cfg 1353 1 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=1) (by decide +kernel)
theorem rows1354 : Fast.Chunk cfg 1354 1 :=
  Fast.Band.valid (r:=14) (k:=25) (s:=1) (by decide +kernel)
theorem rows1355 : Fast.Chunk cfg 1355 1 :=
  Fast.Band.valid (r:=14) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
