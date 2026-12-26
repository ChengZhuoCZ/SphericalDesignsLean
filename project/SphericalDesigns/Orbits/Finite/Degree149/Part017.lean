import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows102 : Fast.Chunk cfg 102 2 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 2 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)
theorem rows106 : Fast.Chunk cfg 106 2 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
