import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows537 : Fast.Chunk cfg 537 1 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 1 :=
  Fast.Band.valid (r:=8) (k:=22) (s:=2) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 1 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
