import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 1 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 1 :=
  Fast.Band.valid (r:=1) (k:=41) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 1 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
