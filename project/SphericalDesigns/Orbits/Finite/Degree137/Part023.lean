import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows69 : Fast.Chunk cfg 69 1 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=2) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 1 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=2) (by decide +kernel)
theorem rows71 : Fast.Chunk cfg 71 1 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
