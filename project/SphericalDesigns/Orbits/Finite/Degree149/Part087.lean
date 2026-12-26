import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows518 : Fast.Chunk cfg 518 2 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 2 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=2) (by decide +kernel)
theorem rows522 : Fast.Chunk cfg 522 2 :=
  Fast.Band.valid (r:=9) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
