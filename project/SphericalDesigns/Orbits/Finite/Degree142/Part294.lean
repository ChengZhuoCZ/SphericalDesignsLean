import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows882 : Fast.Chunk cfg 882 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=1) (by decide +kernel)
theorem rows883 : Fast.Chunk cfg 883 1 :=
  Fast.Band.valid (r:=7) (k:=51) (s:=1) (by decide +kernel)
theorem rows884 : Fast.Chunk cfg 884 1 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
