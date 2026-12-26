import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows149 : Fast.Chunk cfg 149 3 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 3 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
