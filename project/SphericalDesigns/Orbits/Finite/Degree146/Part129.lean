import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows387 : Fast.Chunk cfg 387 1 :=
  Fast.Band.valid (r:=2) (k:=102) (s:=1) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 1 :=
  Fast.Band.valid (r:=2) (k:=103) (s:=1) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 1 :=
  Fast.Band.valid (r:=2) (k:=104) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
