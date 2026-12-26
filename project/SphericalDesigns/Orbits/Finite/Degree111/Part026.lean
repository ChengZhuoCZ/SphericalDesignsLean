import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 4 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 4 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 4 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
