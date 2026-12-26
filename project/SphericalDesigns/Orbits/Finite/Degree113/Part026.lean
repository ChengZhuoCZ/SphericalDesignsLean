import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows233 : Fast.Chunk cfg 233 3 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 3 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=2) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 3 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
