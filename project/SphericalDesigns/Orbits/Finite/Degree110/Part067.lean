import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows399 : Fast.Chunk cfg 399 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=1) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 2 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
