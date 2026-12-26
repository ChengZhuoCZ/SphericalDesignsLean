import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows435 : Fast.Chunk cfg 435 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=2) (by decide +kernel)
theorem rows436 : Fast.Chunk cfg 436 1 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 1 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
