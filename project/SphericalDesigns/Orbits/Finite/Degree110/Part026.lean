import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 2 :=
  Fast.Band.valid (r:=1) (k:=46) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 2 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=1) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 2 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
