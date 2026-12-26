import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows402 : Fast.Chunk cfg 402 1 :=
  Fast.Band.valid (r:=2) (k:=111) (s:=1) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 1 :=
  Fast.Band.valid (r:=2) (k:=112) (s:=1) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 1 :=
  Fast.Band.valid (r:=2) (k:=113) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
