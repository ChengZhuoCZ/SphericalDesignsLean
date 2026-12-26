import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows537 : Fast.Chunk cfg 537 1 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=1) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 1 :=
  Fast.Band.valid (r:=4) (k:=3) (s:=1) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 1 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
