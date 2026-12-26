import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows89 : Fast.Chunk cfg 89 3 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 3 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows95 : Fast.Chunk cfg 95 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
