import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows492 : Fast.Chunk cfg 492 1 :=
  Fast.Band.valid (r:=3) (k:=100) (s:=1) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 1 :=
  Fast.Band.valid (r:=3) (k:=101) (s:=1) (by decide +kernel)
theorem rows494 : Fast.Chunk cfg 494 1 :=
  Fast.Band.valid (r:=3) (k:=102) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
