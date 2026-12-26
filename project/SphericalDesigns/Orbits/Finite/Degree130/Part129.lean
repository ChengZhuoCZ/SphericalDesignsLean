import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows387 : Fast.Chunk cfg 387 1 :=
  Fast.Band.valid (r:=3) (k:=25) (s:=1) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 1 :=
  Fast.Band.valid (r:=3) (k:=26) (s:=1) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 1 :=
  Fast.Band.valid (r:=3) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
