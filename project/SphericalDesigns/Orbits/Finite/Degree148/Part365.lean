import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1095 : Fast.Chunk cfg 1095 1 :=
  Fast.Band.valid (r:=11) (k:=7) (s:=1) (by decide +kernel)
theorem rows1096 : Fast.Chunk cfg 1096 1 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)
theorem rows1097 : Fast.Chunk cfg 1097 1 :=
  Fast.Band.valid (r:=11) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
