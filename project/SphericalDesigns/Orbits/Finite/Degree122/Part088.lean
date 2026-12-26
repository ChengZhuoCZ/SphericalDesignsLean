import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows264 : Fast.Chunk cfg 264 1 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows266 : Fast.Chunk cfg 266 1 :=
  Fast.Band.valid (r:=2) (k:=29) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
