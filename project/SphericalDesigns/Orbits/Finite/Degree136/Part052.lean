import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 1 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=1) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 1 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 1 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
