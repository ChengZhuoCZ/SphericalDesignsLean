import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows546 : Fast.Chunk cfg 546 1 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)
theorem rows547 : Fast.Chunk cfg 547 1 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)
theorem rows548 : Fast.Chunk cfg 548 1 :=
  Fast.Band.valid (r:=4) (k:=53) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
