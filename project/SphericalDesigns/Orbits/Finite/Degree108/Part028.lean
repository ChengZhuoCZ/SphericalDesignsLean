import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 2 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 2 :=
  Fast.Band.valid (r:=1) (k:=62) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 2 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
