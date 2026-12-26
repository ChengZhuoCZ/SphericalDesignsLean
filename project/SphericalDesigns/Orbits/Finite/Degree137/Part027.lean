import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows81 : Fast.Chunk cfg 81 1 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=2) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 1 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows83 : Fast.Chunk cfg 83 1 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
