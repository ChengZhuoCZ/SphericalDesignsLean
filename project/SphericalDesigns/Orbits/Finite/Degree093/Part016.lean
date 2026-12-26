import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows140 : Fast.Chunk cfg 140 3 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=2) (by decide +kernel)
theorem rows143 : Fast.Chunk cfg 143 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 3 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
