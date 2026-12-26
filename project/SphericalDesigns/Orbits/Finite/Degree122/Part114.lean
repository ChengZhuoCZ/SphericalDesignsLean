import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows342 : Fast.Chunk cfg 342 1 :=
  Fast.Band.valid (r:=2) (k:=105) (s:=1) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 1 :=
  Fast.Band.valid (r:=2) (k:=106) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 1 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
