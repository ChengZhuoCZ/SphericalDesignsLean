import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 2 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 9 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 7 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087
