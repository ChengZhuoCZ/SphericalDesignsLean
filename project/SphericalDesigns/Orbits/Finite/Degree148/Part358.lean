import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1074 : Fast.Chunk cfg 1074 1 :=
  Fast.Band.valid (r:=10) (k:=35) (s:=1) (by decide +kernel)
theorem rows1075 : Fast.Chunk cfg 1075 1 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=1) (by decide +kernel)
theorem rows1076 : Fast.Chunk cfg 1076 1 :=
  Fast.Band.valid (r:=10) (k:=37) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
