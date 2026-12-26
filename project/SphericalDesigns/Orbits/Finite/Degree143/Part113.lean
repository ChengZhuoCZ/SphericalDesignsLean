import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows677 : Fast.Chunk cfg 677 2 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=2) (by decide +kernel)
theorem rows679 : Fast.Chunk cfg 679 2 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows681 : Fast.Chunk cfg 681 2 :=
  Fast.Band.valid (r:=17) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
