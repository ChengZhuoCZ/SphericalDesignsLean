import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows882 : Fast.Chunk cfg 882 1 :=
  Fast.Band.valid (r:=14) (k:=86) (s:=2) (by decide +kernel)
theorem rows883 : Fast.Chunk cfg 883 1 :=
  Fast.Band.valid (r:=14) (k:=88) (s:=2) (by decide +kernel)
theorem rows884 : Fast.Chunk cfg 884 1 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
