import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows78 : Fast.Chunk cfg 78 1 :=
  Fast.Band.valid (r:=0) (k:=79) (s:=1) (by decide +kernel)
theorem rows79 : Fast.Chunk cfg 79 1 :=
  Fast.Band.valid (r:=0) (k:=80) (s:=1) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 1 :=
  Fast.Band.valid (r:=0) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
