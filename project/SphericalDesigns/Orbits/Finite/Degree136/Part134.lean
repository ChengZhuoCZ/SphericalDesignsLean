import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows402 : Fast.Chunk cfg 402 1 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=1) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 1 :=
  Fast.Band.valid (r:=3) (k:=17) (s:=1) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 1 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
