import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1368 : Fast.Chunk cfg 1368 1 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=1) (by decide +kernel)
theorem rows1369 : Fast.Chunk cfg 1369 1 :=
  Fast.Band.valid (r:=15) (k:=5) (s:=1) (by decide +kernel)
theorem rows1370 : Fast.Chunk cfg 1370 1 :=
  Fast.Band.valid (r:=15) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
