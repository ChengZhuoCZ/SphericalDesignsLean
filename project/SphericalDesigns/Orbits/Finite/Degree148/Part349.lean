import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1047 : Fast.Chunk cfg 1047 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows1048 : Fast.Chunk cfg 1048 1 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)
theorem rows1049 : Fast.Chunk cfg 1049 1 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
