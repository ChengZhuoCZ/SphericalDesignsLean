import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows564 : Fast.Chunk cfg 564 1 :=
  Fast.Band.valid (r:=4) (k:=25) (s:=1) (by decide +kernel)
theorem rows565 : Fast.Chunk cfg 565 1 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=1) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 1 :=
  Fast.Band.valid (r:=4) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
