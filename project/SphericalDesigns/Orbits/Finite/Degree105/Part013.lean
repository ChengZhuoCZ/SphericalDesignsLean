import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows78 : Fast.Chunk cfg 78 2 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=2) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 2 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 2 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
