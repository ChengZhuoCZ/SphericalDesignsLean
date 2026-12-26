import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows495 : Fast.Chunk cfg 495 2 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=1) (by decide +kernel)
theorem rows497 : Fast.Chunk cfg 497 2 :=
  Fast.Band.valid (r:=4) (k:=74) (s:=1) (by decide +kernel)
theorem rows499 : Fast.Chunk cfg 499 2 :=
  Fast.Band.valid (r:=4) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
