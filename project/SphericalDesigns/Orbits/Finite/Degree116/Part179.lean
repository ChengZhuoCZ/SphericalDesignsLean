import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows537 : Fast.Chunk cfg 537 1 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 1 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 1 :=
  Fast.Band.valid (r:=5) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
