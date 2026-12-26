import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 3 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 3 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
