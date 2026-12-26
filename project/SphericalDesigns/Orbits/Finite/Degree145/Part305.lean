import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows915 : Fast.Chunk cfg 915 1 :=
  Fast.Band.valid (r:=15) (k:=62) (s:=2) (by decide +kernel)
theorem rows916 : Fast.Chunk cfg 916 1 :=
  Fast.Band.valid (r:=15) (k:=64) (s:=2) (by decide +kernel)
theorem rows917 : Fast.Chunk cfg 917 1 :=
  Fast.Band.valid (r:=15) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
