import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows24 : Fast.Chunk cfg 24 1 :=
  Fast.Band.valid (r:=0) (k:=25) (s:=1) (by decide +kernel)
theorem rows25 : Fast.Chunk cfg 25 1 :=
  Fast.Band.valid (r:=0) (k:=26) (s:=1) (by decide +kernel)
theorem rows26 : Fast.Chunk cfg 26 1 :=
  Fast.Band.valid (r:=0) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
