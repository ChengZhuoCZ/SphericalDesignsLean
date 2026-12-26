import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows852 : Fast.Chunk cfg 852 1 :=
  Fast.Band.valid (r:=9) (k:=34) (s:=1) (by decide +kernel)
theorem rows853 : Fast.Chunk cfg 853 1 :=
  Fast.Band.valid (r:=9) (k:=35) (s:=1) (by decide +kernel)
theorem rows854 : Fast.Chunk cfg 854 1 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
