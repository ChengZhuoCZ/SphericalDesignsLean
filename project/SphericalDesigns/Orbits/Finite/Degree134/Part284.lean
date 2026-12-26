import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows852 : Fast.Chunk cfg 852 1 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=1) (by decide +kernel)
theorem rows853 : Fast.Chunk cfg 853 1 :=
  Fast.Band.valid (r:=7) (k:=77) (s:=1) (by decide +kernel)
theorem rows854 : Fast.Chunk cfg 854 1 :=
  Fast.Band.valid (r:=7) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
