import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows287 : Fast.Chunk cfg 287 3 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=2) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 3 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=2) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 3 :=
  Fast.Band.valid (r:=5) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
