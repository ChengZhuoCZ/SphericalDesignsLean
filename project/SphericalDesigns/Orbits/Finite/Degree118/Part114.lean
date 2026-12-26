import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows677 : Fast.Chunk cfg 677 2 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)
theorem rows679 : Fast.Chunk cfg 679 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)
theorem rows681 : Fast.Chunk cfg 681 2 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
