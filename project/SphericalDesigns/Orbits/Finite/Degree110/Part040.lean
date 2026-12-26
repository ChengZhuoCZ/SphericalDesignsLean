import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 2 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 2 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows243 : Fast.Chunk cfg 243 2 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
