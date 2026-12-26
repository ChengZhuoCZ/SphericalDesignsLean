import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows170 : Fast.Chunk cfg 170 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 3 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=2) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 3 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
