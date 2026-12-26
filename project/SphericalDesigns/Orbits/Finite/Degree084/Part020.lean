import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows291 : Fast.Chunk cfg 291 5 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 5 :=
  Fast.Band.valid (r:=4) (k:=5) (s:=1) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 5 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
