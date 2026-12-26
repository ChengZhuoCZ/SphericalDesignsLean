import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows489 : Fast.Chunk cfg 489 1 :=
  Fast.Band.valid (r:=9) (k:=26) (s:=2) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 1 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=2) (by decide +kernel)
theorem rows491 : Fast.Chunk cfg 491 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
