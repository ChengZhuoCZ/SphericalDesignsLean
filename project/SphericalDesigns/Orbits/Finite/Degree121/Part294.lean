import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows882 : Fast.Chunk cfg 882 1 :=
  Fast.Band.valid (r:=22) (k:=6) (s:=2) (by decide +kernel)
theorem rows883 : Fast.Chunk cfg 883 1 :=
  Fast.Band.valid (r:=22) (k:=8) (s:=2) (by decide +kernel)
theorem rows884 : Fast.Chunk cfg 884 1 :=
  Fast.Band.valid (r:=22) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
