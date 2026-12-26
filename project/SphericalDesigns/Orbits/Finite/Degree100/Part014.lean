import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows124 : Fast.Chunk cfg 124 3 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 3 :=
  Fast.Band.valid (r:=1) (k:=27) (s:=1) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 3 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
