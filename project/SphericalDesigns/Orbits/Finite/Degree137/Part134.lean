import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows402 : Fast.Chunk cfg 402 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=2) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
