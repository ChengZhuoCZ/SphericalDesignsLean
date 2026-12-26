import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 2 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=1) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 2 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)
theorem rows124 : Fast.Chunk cfg 124 2 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
