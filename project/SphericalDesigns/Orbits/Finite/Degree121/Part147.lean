import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows441 : Fast.Chunk cfg 441 1 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)
theorem rows442 : Fast.Chunk cfg 442 1 :=
  Fast.Band.valid (r:=8) (k:=22) (s:=2) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 1 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
