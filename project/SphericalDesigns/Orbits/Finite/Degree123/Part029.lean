import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows256 : Fast.Chunk cfg 256 3 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=2) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 3 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)
theorem rows262 : Fast.Chunk cfg 262 3 :=
  Fast.Band.valid (r:=4) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
