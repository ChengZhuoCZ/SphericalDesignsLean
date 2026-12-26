import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1050 : Fast.Chunk cfg 1050 1 :=
  Fast.Band.valid (r:=10) (k:=11) (s:=1) (by decide +kernel)
theorem rows1051 : Fast.Chunk cfg 1051 1 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)
theorem rows1052 : Fast.Chunk cfg 1052 1 :=
  Fast.Band.valid (r:=10) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
