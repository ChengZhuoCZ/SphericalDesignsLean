import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows882 : Fast.Chunk cfg 882 1 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=1) (by decide +kernel)
theorem rows883 : Fast.Chunk cfg 883 1 :=
  Fast.Band.valid (r:=9) (k:=29) (s:=1) (by decide +kernel)
theorem rows884 : Fast.Chunk cfg 884 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
