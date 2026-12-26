import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 5 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 4 :=
  Fast.Band.valid (r:=2) (k:=65) (s:=1) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 5 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
