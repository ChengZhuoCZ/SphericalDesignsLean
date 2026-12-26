import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows518 : Fast.Chunk cfg 518 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 2 :=
  Fast.Band.valid (r:=5) (k:=26) (s:=1) (by decide +kernel)
theorem rows522 : Fast.Chunk cfg 522 2 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
