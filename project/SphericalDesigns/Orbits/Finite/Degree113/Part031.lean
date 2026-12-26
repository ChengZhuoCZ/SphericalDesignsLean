import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows278 : Fast.Chunk cfg 278 3 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 3 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=2) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 3 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
