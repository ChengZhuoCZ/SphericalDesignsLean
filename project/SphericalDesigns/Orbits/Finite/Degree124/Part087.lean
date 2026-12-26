import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows261 : Fast.Chunk cfg 261 1 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)
theorem rows262 : Fast.Chunk cfg 262 1 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 1 :=
  Fast.Band.valid (r:=2) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
