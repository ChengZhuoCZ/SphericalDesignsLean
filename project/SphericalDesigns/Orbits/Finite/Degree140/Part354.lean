import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1062 : Fast.Chunk cfg 1062 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=1) (by decide +kernel)
theorem rows1063 : Fast.Chunk cfg 1063 1 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
