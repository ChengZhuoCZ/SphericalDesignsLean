import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows489 : Fast.Chunk cfg 489 1 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=1) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 1 :=
  Fast.Band.valid (r:=4) (k:=27) (s:=1) (by decide +kernel)
theorem rows491 : Fast.Chunk cfg 491 1 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
