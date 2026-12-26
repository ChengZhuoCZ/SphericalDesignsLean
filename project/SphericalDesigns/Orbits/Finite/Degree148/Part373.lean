import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1119 : Fast.Chunk cfg 1119 1 :=
  Fast.Band.valid (r:=11) (k:=31) (s:=1) (by decide +kernel)
theorem rows1120 : Fast.Chunk cfg 1120 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=1) (by decide +kernel)
theorem rows1121 : Fast.Chunk cfg 1121 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
