import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1104 : Fast.Chunk cfg 1104 1 :=
  Fast.Band.valid (r:=20) (k:=50) (s:=2) (by decide +kernel)
theorem rows1105 : Fast.Chunk cfg 1105 1 :=
  Fast.Band.valid (r:=20) (k:=52) (s:=2) (by decide +kernel)
theorem rows1106 : Fast.Chunk cfg 1106 1 :=
  Fast.Band.valid (r:=20) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
