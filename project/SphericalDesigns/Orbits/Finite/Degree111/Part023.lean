import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 4 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 4 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 4 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
