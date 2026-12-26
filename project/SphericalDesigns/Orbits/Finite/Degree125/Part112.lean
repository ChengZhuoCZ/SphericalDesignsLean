import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows664 : Fast.Chunk cfg 664 2 :=
  Fast.Band.valid (r:=17) (k:=4) (s:=2) (by decide +kernel)
theorem rows666 : Fast.Chunk cfg 666 2 :=
  Fast.Band.valid (r:=17) (k:=8) (s:=2) (by decide +kernel)
theorem rows668 : Fast.Chunk cfg 668 2 :=
  Fast.Band.valid (r:=17) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
