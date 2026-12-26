import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 2 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=1) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 2 :=
  Fast.Band.valid (r:=1) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
