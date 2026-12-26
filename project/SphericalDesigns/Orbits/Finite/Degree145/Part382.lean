import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1146 : Fast.Chunk cfg 1146 1 :=
  Fast.Band.valid (r:=22) (k:=6) (s:=2) (by decide +kernel)
theorem rows1147 : Fast.Chunk cfg 1147 1 :=
  Fast.Band.valid (r:=22) (k:=8) (s:=2) (by decide +kernel)
theorem rows1148 : Fast.Chunk cfg 1148 1 :=
  Fast.Band.valid (r:=22) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
