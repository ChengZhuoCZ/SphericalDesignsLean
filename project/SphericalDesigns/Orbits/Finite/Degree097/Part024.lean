import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows213 : Fast.Chunk cfg 213 3 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)
theorem rows216 : Fast.Chunk cfg 216 3 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 3 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
