import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 1 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=2) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 1 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 1 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
