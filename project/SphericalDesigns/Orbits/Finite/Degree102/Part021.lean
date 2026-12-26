import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 2 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 2 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=1) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
