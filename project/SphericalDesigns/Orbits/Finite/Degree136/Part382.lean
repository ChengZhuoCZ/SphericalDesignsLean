import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1146 : Fast.Chunk cfg 1146 1 :=
  Fast.Band.valid (r:=12) (k:=31) (s:=1) (by decide +kernel)
theorem rows1147 : Fast.Chunk cfg 1147 1 :=
  Fast.Band.valid (r:=12) (k:=32) (s:=1) (by decide +kernel)
theorem rows1148 : Fast.Chunk cfg 1148 1 :=
  Fast.Band.valid (r:=12) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
