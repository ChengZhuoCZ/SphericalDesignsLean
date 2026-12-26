import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows114 : Fast.Chunk cfg 114 2 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)
theorem rows116 : Fast.Chunk cfg 116 2 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=1) (by decide +kernel)
theorem rows118 : Fast.Chunk cfg 118 2 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
