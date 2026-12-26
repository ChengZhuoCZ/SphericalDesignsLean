import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows401 : Fast.Chunk cfg 401 2 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 2 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=2) (by decide +kernel)
theorem rows405 : Fast.Chunk cfg 405 2 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
