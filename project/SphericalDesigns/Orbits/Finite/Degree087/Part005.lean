import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows128 : Fast.Chunk cfg 128 9 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=2) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 9 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 5 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087
