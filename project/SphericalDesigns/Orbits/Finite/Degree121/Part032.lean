import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows96 : Fast.Chunk cfg 96 1 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows97 : Fast.Chunk cfg 97 1 :=
  Fast.Band.valid (r:=1) (k:=74) (s:=2) (by decide +kernel)
theorem rows98 : Fast.Chunk cfg 98 1 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
