import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows178 : Fast.Chunk cfg 178 1 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=2) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 9 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows188 : Fast.Chunk cfg 188 9 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087
