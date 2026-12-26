import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows537 : Fast.Chunk cfg 537 1 :=
  Fast.Band.valid (r:=5) (k:=3) (s:=1) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 1 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=1) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 1 :=
  Fast.Band.valid (r:=5) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
