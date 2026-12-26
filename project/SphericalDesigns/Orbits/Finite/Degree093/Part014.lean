import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows124 : Fast.Chunk cfg 124 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=2) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 3 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 3 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
