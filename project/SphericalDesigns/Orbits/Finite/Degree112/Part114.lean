import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows678 : Fast.Chunk cfg 678 1 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=1) (by decide +kernel)
theorem rows679 : Fast.Chunk cfg 679 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows681 : Fast.Chunk cfg 681 2 :=
  Fast.Band.valid (r:=8) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
