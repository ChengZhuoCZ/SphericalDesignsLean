import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows129 : Fast.Chunk cfg 129 1 :=
  Fast.Band.valid (r:=1) (k:=3) (s:=1) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 1 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)
theorem rows131 : Fast.Chunk cfg 131 1 :=
  Fast.Band.valid (r:=1) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
