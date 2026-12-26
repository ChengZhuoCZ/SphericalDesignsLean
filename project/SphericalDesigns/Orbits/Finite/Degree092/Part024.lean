import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows213 : Fast.Chunk cfg 213 3 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)
theorem rows216 : Fast.Chunk cfg 216 3 :=
  Fast.Band.valid (r:=2) (k:=39) (s:=1) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
