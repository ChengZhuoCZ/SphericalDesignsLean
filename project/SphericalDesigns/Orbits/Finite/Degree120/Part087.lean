import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows518 : Fast.Chunk cfg 518 2 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=1) (by decide +kernel)
theorem rows522 : Fast.Chunk cfg 522 2 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
