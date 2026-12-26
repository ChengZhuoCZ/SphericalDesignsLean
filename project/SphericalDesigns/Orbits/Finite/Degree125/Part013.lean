import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows78 : Fast.Chunk cfg 78 2 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 2 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 2 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
