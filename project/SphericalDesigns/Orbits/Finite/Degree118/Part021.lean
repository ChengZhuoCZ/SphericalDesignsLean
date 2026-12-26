import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 2 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=1) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 2 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=1) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 2 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
