import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows553 : Fast.Chunk cfg 553 2 :=
  Fast.Band.valid (r:=11) (k:=52) (s:=2) (by decide +kernel)
theorem rows555 : Fast.Chunk cfg 555 2 :=
  Fast.Band.valid (r:=11) (k:=56) (s:=2) (by decide +kernel)
theorem rows557 : Fast.Chunk cfg 557 2 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
