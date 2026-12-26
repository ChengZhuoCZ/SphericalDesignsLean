import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1146 : Fast.Chunk cfg 1146 1 :=
  Fast.Band.valid (r:=12) (k:=19) (s:=1) (by decide +kernel)
theorem rows1147 : Fast.Chunk cfg 1147 1 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=1) (by decide +kernel)
theorem rows1148 : Fast.Chunk cfg 1148 1 :=
  Fast.Band.valid (r:=12) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
