import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1086 : Fast.Chunk cfg 1086 1 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=1) (by decide +kernel)
theorem rows1087 : Fast.Chunk cfg 1087 1 :=
  Fast.Band.valid (r:=9) (k:=53) (s:=1) (by decide +kernel)
theorem rows1088 : Fast.Chunk cfg 1088 1 :=
  Fast.Band.valid (r:=9) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
