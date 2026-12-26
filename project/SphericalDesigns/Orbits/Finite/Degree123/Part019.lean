import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows167 : Fast.Chunk cfg 167 3 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 3 :=
  Fast.Band.valid (r:=2) (k:=102) (s:=2) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 3 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
