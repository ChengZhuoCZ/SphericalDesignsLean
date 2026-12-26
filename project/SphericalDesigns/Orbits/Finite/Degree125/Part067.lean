import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows399 : Fast.Chunk cfg 399 2 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=2) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 2 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
