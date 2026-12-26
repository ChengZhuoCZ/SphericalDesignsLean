import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows435 : Fast.Chunk cfg 435 1 :=
  Fast.Band.valid (r:=3) (k:=19) (s:=1) (by decide +kernel)
theorem rows436 : Fast.Chunk cfg 436 1 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=1) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 1 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
