import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows323 : Fast.Chunk cfg 323 4 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=2) (by decide +kernel)
theorem rows327 : Fast.Chunk cfg 327 4 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 4 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
