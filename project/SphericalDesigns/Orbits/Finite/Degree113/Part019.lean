import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows170 : Fast.Chunk cfg 170 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=2) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 3 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 3 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
