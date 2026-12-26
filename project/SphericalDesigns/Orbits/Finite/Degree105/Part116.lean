import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows678 : Fast.Chunk cfg 678 1 :=
  Fast.Band.valid (r:=19) (k:=28) (s:=2) (by decide +kernel)
theorem rows679 : Fast.Chunk cfg 679 2 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)
theorem rows681 : Fast.Chunk cfg 681 2 :=
  Fast.Band.valid (r:=20) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
