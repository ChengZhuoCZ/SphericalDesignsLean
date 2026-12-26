import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows238 : Fast.Chunk cfg 238 3 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 3 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=2) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 3 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
