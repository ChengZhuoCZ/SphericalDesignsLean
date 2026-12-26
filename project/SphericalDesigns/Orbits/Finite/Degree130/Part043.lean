import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows129 : Fast.Chunk cfg 129 1 :=
  Fast.Band.valid (r:=0) (k:=130) (s:=1) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 1 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows131 : Fast.Chunk cfg 131 1 :=
  Fast.Band.valid (r:=1) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
