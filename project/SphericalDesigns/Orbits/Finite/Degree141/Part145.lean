import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows435 : Fast.Chunk cfg 435 1 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=2) (by decide +kernel)
theorem rows436 : Fast.Chunk cfg 436 1 :=
  Fast.Band.valid (r:=6) (k:=82) (s:=2) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 1 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
