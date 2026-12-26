import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows24 : Fast.Chunk cfg 24 2 :=
  Fast.Band.valid (r:=0) (k:=25) (s:=1) (by decide +kernel)
theorem rows26 : Fast.Chunk cfg 26 2 :=
  Fast.Band.valid (r:=0) (k:=27) (s:=1) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 2 :=
  Fast.Band.valid (r:=0) (k:=29) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
