import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows114 : Fast.Chunk cfg 114 1 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=2) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 1 :=
  Fast.Band.valid (r:=1) (k:=86) (s:=2) (by decide +kernel)
theorem rows116 : Fast.Chunk cfg 116 1 :=
  Fast.Band.valid (r:=1) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
