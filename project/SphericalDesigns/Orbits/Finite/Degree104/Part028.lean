import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 2 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=1) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 2 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 2 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
