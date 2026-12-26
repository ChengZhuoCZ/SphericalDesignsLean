import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1107 : Fast.Chunk cfg 1107 1 :=
  Fast.Band.valid (r:=11) (k:=19) (s:=1) (by decide +kernel)
theorem rows1108 : Fast.Chunk cfg 1108 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)
theorem rows1109 : Fast.Chunk cfg 1109 1 :=
  Fast.Band.valid (r:=11) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
