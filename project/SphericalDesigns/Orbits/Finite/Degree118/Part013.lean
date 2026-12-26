import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows78 : Fast.Chunk cfg 78 2 :=
  Fast.Band.valid (r:=0) (k:=79) (s:=1) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 2 :=
  Fast.Band.valid (r:=0) (k:=81) (s:=1) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 2 :=
  Fast.Band.valid (r:=0) (k:=83) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
