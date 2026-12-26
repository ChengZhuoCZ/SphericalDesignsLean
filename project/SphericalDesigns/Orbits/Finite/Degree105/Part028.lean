import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows166 : Fast.Chunk cfg 166 2 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=2) (by decide +kernel)
theorem rows168 : Fast.Chunk cfg 168 2 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 2 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
