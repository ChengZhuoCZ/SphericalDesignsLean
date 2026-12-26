import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows247 : Fast.Chunk cfg 247 3 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows250 : Fast.Chunk cfg 250 3 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=2) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 3 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
