import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows852 : Fast.Chunk cfg 852 1 :=
  Fast.Band.valid (r:=16) (k:=42) (s:=2) (by decide +kernel)
theorem rows853 : Fast.Chunk cfg 853 1 :=
  Fast.Band.valid (r:=16) (k:=44) (s:=2) (by decide +kernel)
theorem rows854 : Fast.Chunk cfg 854 1 :=
  Fast.Band.valid (r:=16) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
