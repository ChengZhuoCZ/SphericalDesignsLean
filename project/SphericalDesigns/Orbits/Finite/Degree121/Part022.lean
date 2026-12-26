import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 1 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 1 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=2) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 1 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
