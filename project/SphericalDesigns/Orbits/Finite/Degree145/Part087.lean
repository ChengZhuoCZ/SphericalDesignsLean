import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows261 : Fast.Chunk cfg 261 1 :=
  Fast.Band.valid (r:=3) (k:=98) (s:=2) (by decide +kernel)
theorem rows262 : Fast.Chunk cfg 262 1 :=
  Fast.Band.valid (r:=3) (k:=100) (s:=2) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 1 :=
  Fast.Band.valid (r:=3) (k:=102) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
