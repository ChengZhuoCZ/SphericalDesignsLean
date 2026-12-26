import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows561 : Fast.Chunk cfg 561 1 :=
  Fast.Band.valid (r:=5) (k:=27) (s:=1) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 1 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 1 :=
  Fast.Band.valid (r:=5) (k:=29) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
