import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows489 : Fast.Chunk cfg 489 1 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=2) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 1 :=
  Fast.Band.valid (r:=8) (k:=46) (s:=2) (by decide +kernel)
theorem rows491 : Fast.Chunk cfg 491 1 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
