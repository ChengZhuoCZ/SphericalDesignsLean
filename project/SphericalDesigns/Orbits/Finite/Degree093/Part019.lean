import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows167 : Fast.Chunk cfg 167 3 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=2) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 3 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 2 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
