import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows561 : Fast.Chunk cfg 561 1 :=
  Fast.Band.valid (r:=9) (k:=62) (s:=2) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 1 :=
  Fast.Band.valid (r:=9) (k:=64) (s:=2) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 1 :=
  Fast.Band.valid (r:=9) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
