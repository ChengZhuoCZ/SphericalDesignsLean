import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows401 : Fast.Chunk cfg 401 2 :=
  Fast.Band.valid (r:=8) (k:=68) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 1 :=
  Fast.Band.valid (r:=8) (k:=72) (s:=2) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
