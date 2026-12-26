import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows387 : Fast.Chunk cfg 387 1 :=
  Fast.Band.valid (r:=3) (k:=1) (s:=1) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 1 :=
  Fast.Band.valid (r:=3) (k:=2) (s:=1) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 1 :=
  Fast.Band.valid (r:=3) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
