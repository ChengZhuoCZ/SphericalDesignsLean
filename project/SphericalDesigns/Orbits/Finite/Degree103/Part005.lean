import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows71 : Fast.Chunk cfg 71 5 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 5 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=2) (by decide +kernel)
theorem rows81 : Fast.Chunk cfg 81 5 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
