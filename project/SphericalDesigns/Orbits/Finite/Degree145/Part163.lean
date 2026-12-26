import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows489 : Fast.Chunk cfg 489 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=2) (by decide +kernel)
theorem rows491 : Fast.Chunk cfg 491 1 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
