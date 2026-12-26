import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1383 : Fast.Chunk cfg 1383 1 :=
  Fast.Band.valid (r:=15) (k:=19) (s:=1) (by decide +kernel)
theorem rows1384 : Fast.Chunk cfg 1384 1 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=1) (by decide +kernel)
theorem rows1385 : Fast.Chunk cfg 1385 1 :=
  Fast.Band.valid (r:=15) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
