import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows81 : Fast.Chunk cfg 81 3 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=2) (by decide +kernel)
theorem rows84 : Fast.Chunk cfg 84 3 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows87 : Fast.Chunk cfg 87 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
