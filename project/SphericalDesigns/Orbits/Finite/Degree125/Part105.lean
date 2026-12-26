import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows624 : Fast.Chunk cfg 624 2 :=
  Fast.Band.valid (r:=14) (k:=32) (s:=2) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 2 :=
  Fast.Band.valid (r:=14) (k:=36) (s:=2) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 1 :=
  Fast.Band.valid (r:=14) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
