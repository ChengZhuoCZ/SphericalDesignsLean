import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1116 : Fast.Chunk cfg 1116 1 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=1) (by decide +kernel)
theorem rows1117 : Fast.Chunk cfg 1117 1 :=
  Fast.Band.valid (r:=11) (k:=29) (s:=1) (by decide +kernel)
theorem rows1118 : Fast.Chunk cfg 1118 1 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
