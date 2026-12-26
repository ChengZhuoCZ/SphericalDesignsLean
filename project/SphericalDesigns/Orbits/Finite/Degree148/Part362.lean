import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1086 : Fast.Chunk cfg 1086 1 :=
  Fast.Band.valid (r:=10) (k:=47) (s:=1) (by decide +kernel)
theorem rows1087 : Fast.Chunk cfg 1087 1 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=1) (by decide +kernel)
theorem rows1088 : Fast.Chunk cfg 1088 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
