import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1395 : Fast.Chunk cfg 1395 1 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=1) (by decide +kernel)
theorem rows1396 : Fast.Chunk cfg 1396 1 :=
  Fast.Band.valid (r:=16) (k:=5) (s:=1) (by decide +kernel)
theorem rows1397 : Fast.Chunk cfg 1397 1 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
