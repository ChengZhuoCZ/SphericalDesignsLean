import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 2 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 2 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=2) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 2 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
