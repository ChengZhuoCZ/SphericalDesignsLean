import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows198 : Fast.Chunk cfg 198 1 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=1) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 1 :=
  Fast.Band.valid (r:=1) (k:=53) (s:=1) (by decide +kernel)
theorem rows200 : Fast.Chunk cfg 200 1 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
