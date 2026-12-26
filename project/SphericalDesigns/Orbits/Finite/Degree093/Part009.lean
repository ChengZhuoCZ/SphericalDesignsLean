import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows79 : Fast.Chunk cfg 79 3 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=2) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 3 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
