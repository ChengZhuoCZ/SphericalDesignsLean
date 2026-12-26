import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows124 : Fast.Chunk cfg 124 6 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=1) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 6 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 6 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
