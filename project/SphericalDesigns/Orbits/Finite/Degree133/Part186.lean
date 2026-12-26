import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows558 : Fast.Chunk cfg 558 1 :=
  Fast.Band.valid (r:=9) (k:=56) (s:=2) (by decide +kernel)
theorem rows559 : Fast.Chunk cfg 559 1 :=
  Fast.Band.valid (r:=9) (k:=58) (s:=2) (by decide +kernel)
theorem rows560 : Fast.Chunk cfg 560 1 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
